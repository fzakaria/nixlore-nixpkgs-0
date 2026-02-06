From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Fri, 06 Feb 2026 23:58:44 +0000
Message-ID: <486900.c3863077136@nixpkgs.nixlore.dev>
In-Reply-To: <486900@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#issuecomment-3863077136
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah good catch, i forgot about that. But I still can't reproduce your warning. Do you get the same warning for `pkgs.jellyfin-desktop`? https://github.com/jellyfin/jellyfin-desktop/blob/146c0651bbd51a29d9d16e21457171e3fece373c/src/main.cpp#L445-L456

Oh, I thought you _were_ able to reproduce the warning.

But yeah, with `jellyfin-desktop --log-level warn` I also get
```
Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
```
I hacked together an absolutely atrocious ~100 line NixOS test (most of which I stole from `nixosTests.gnome-extensions`) that reproduces the warning. Maybe that helps.

  The NixOS test
```nix
{ ... }:
{
  name = "opentrack-warning";

  node.pkgsReadOnly = false;

  nodes.machine =
    { pkgs, ... }:
    {
      imports = [ ./common/user-account.nix ];

      # Install opentrack
      environment.systemPackages = [ pkgs.opentrack ];

      # Configure GDM
      services.xserver.enable = true;
      services.displayManager.gdm = {
        enable = true;
        debug = true;
        wayland = true;
      };
      services.displayManager.autoLogin = {
        enable = true;
        user = "alice";
      };

      # Configure Gnome
      services.desktopManager.gnome.enable = true;
      services.desktopManager.gnome.debug = true;

      systemd.user.services = {
        "org.gnome.Shell@wayland" = {
          serviceConfig = {
            ExecStart = [
              # Clear the list before overriding it.
              ""
              # Eval API is now internal so Shell needs to run in unsafe mode.
              # TODO: improve test driver so that it supports openqa-like manipulation
              # that would allow us to drop this mess.
              "${pkgs.gnome-shell}/bin/gnome-shell --unsafe-mode"
            ];
          };
        };

        "opentrack" = {
          description = "opentrack";
          wantedBy = [ "default.target" ];
          after = [ "default.target" ];
          serviceConfig = {
            ExecStartPre = [
              "${pkgs.coreutils}/bin/sleep 5" # meh, but we need to avoid racing GNOME startup
            ];
            ExecStart = [
              "${pkgs.opentrack}/bin/opentrack"
            ];
            Environment = [
              "QT_QPA_PLATFORM=wayland"
              "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/%U/bus"
              "XDG_RUNTIME_DIR=/run/user/%U"
            ];
          };
        };
      };
    };

  testScript =
    { nodes, ... }:
    let
      # Keep line widths somewhat manageable
      user = nodes.machine.users.users.alice;
      uid = toString user.uid;
      bus = "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/${uid}/bus";
      # Run a command in the appropriate user environment
      run = command: "su - ${user.name} -c '${bus} ${command}'";

      # Call javascript in gnome shell, returns a tuple (success, output), where
      # `success` is true if the dbus call was successful and output is what the
      # javascript evaluates to.
      eval =
        command:
        run "gdbus call --session -d org.gnome.Shell -o /org/gnome/Shell -m org.gnome.Shell.Eval ${command}";

      # False when startup is done
      startingUp = eval "Main.layoutManager._startingUp";
    in
    ''
      with subtest("Login to GNOME with GDM"):
          # wait for gdm to start
          machine.wait_for_unit("display-manager.service")
          # wait for the wayland server
          machine.wait_for_file("/run/user/${uid}/wayland-0")
          # wait for alice to be logged in
          machine.wait_for_unit("default.target", "${user.name}")
          # check that logging in has given the user ownership of devices
          # Change back to /dev/snd/timer after systemd-258.1
          assert "alice" in machine.succeed("getfacl -p /dev/dri/card0")

      with subtest("Wait for GNOME Shell"):
          # correct output should be (true, 'false')
          machine.wait_until_succeeds(
              "${startingUp} | grep -q 'true,..false'"
          )

          # Close the Activities view so that Shell can correctly track the focused window.
          machine.send_key("esc")

      with subtest("Wait for opentrack, make screenshot, check for warning"):
          # Wait for opentrack to start
          machine.sleep(7)
          machine.screenshot("screenshot.png")
          print(machine.succeed("${run "journalctl --user -u opentrack | grep 'Connection already associated with an application ID'"}"))
    '';
}
```
> Thanks for the help finding the best solution to this by the way 🙂

Sure, no problem!
