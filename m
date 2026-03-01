From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 11:48:53 +0000
Message-ID: <493446.c3979813506@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3979813506
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following approach really should work now. The idea is to perform all  the NM/MM logic before suspend is called.

```nix
{ pkgs, ... }:

let
  # --- CUSTOM SUSPEND LOGIC ---
  correctSuspendScript = pkgs.writeShellScriptBin "correct-suspend" ''
    # 0. Define the Logger Function
    # We keep the -t for systemd filtering, but add the string inside the message too.
    log() {
        echo "$1";
        ${pkgs.util-linux}/bin/logger -t "CORRECT-SUSPEND" "$1";
    }

    log "[START] Pre-suspend sequence initiated"

    # 1. Check Connection 'wwan'
    log "STEP 1: Disconnecting "wwan" if active."
    if ${pkgs.networkmanager}/bin/nmcli -t -f NAME connection show --active | grep -x "wwan" > /dev/null; then
        if ${pkgs.networkmanager}/bin/nmcli connection down wwan; then
            log "STEP 1: Active 'wwan' connection found and successfully disconnected."
        else
            log "STEP 1: ERROR - 'wwan' was active but failed to disconnect."
        fi
    else
        log "STEP 1: INFO - 'wwan' connection was already idle/disconnected."
    fi

    # 2. Hardware Power State
    log "STEP 2: Setting modem to low-power mode."
    { ${pkgs.modemmanager}/bin/mmcli -m any --set-power-state-low && log "STEP 2: SUCCESS - Modem set to low-power mode."; } || \
      log "STEP 2: WARNING - Could not set modem to low power (check if modem is present)."

    # 3. Disable Radio
    log "STEP 3: About to toggle WWAN radio off."
    if ${pkgs.networkmanager}/bin/nmcli radio wwan off; then
        log "STEP 3: SUCCESS - WWAN radio hardware toggled OFF."
    else
        log "STEP 3: ERROR - Failed to toggle WWAN radio."
    fi

    # Quickly pause to allow to read messages.
    ${pkgs.coreutils}/bin/sleep 1

    # 4. D-Bus Suspend Call
    log "STEP 4: Sending Suspend signal to systemd-logind..."
    ${pkgs.dbus}/bin/dbus-send --system --print-reply \
          --dest=org.freedesktop.login1 \
          /org/freedesktop/login1 \
          org.freedesktop.login1.Manager.Suspend boolean:true
  '';

  # 2. Create the .desktop file
  correctDesktopFile = pkgs.makeDesktopItem {
    name = "correct";
    desktopName = "Correct Suspend";
    exec = "${correctSuspendScript}/bin/correct-suspend";
    icon = "system-suspend";
    comment = "Disable the WWAN and suspend the system";
    categories = [ "System" ];
    terminal = true;
  };
in
{
  # Add to your existing environment.systemPackages
  environment.systemPackages =  [ 
    correctSuspendScript 
    correctDesktopFile 
  ] ++ [ yourOtherPackagesHere];
}
```

Note that `wwan` is the name of my NetworkManager connection. Find yours like this:

```
nmcli connection show --active
wwan     58753149-86fd-438e-ae5d-e9f5886c5f14  gsm       wwan0mbim0 
lo       e7febedb-aa00-494a-b337-7d51952904e7  loopback  lo
```

Then replace `wwan` with your connection name in step 1, in all places.

In order to suspend, search for "Correct Suspend" in your apps and select it. Also make sure to disable automatic suspend and suspend on lid close; always call "Correct Suspend" manually.

for checking logs run: `journalctl -xb | grep CORRECT-SUSPEND`

You no longer need `systemd.services.ModemManager-stop-before-sleep` in your config. Instead, just keep `systemd.services.ModemManager-restart-after-resume`. You will still have to enable `nmcli radio wwan on` on resume (this should be easy to automate with an additional script or by just adding that line to `ModemManager-restart-after-resume`'s ExecStart (you need to turn it into a list)).
