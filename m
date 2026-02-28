From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils
Date: Sat, 28 Feb 2026 22:10:22 +0000
Message-ID: <495290.c3978103119@nixpkgs.nixlore.dev>
In-Reply-To: <495290@nixpkgs.nixlore.dev>
References: <495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495290#issuecomment-3978103119
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info! 

I'm not entirely sure about why it doesn't go with the cached version, most of my packages get pulled just fine. 

Only thing I found in my config is a steam overlay to set higher cpu and io prio via a systemd scope:

```nix
    (writeShellScriptBin "steam" ''
      #!/bin/sh
      # Change to home directory to avoid sandbox issues with /etc/nixos
      cd ~ || cd /tmp
      # Use systemd-run to apply CPU and IO scheduling priority (works unprivileged)
      exec ${pkgs.systemd}/bin/systemd-run --user --scope -p CPUWeight=2000 -p IOWeight=2000 ${pkgs.steam}/bin/steam "$@"
    '')
```
```nix
self: super: {
  steam = super.steam.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ super.coreutils ];
    postInstall = ''
      ${old.postInstall or ""}
      # Rewrite Exec line in desktop file so it uses the wrapper from PATH
      if [ -f "$out/share/applications/steam.desktop" ]; then
        ${super.coreutils}/bin/sed -i 's|^Exec=.*|Exec=steam %U|' "$out/share/applications/steam.desktop" || true
      fi
    '';
  });
}
```

Kinda fits my dependency tree: Lutris builds Steam, Steam builds coreutils. (Why does it tho? I don't overwrite any of coreutils extensions, so shouldn't it be fine using the cached one for the super call?) 

I'm running a 9950x3d limited to 4 jobs/cores, so it shouldn't be a perfomance problem. Running the build with 1 job / 32 cores is faster, but crashes on the same 'hangup' call. (48s instead of 60s.)


I managed to fix it for me by not using coreutils in the steam overlay and instead using the nix builtin substituteInPlace: 

```nix
self: super: {
  steam = super.steam.overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or [ ]);
    postInstall = ''
      ${old.postInstall or ""}
      if [ -f "$out/share/applications/steam.desktop" ]; then
        substituteInPlace "$out/share/applications/steam.desktop" \
          --replace-fail \
          "$(grep '^Exec=' "$out/share/applications/steam.desktop")" \
          "Exec=steam %U" || true
      fi
    '';
  });
}
```


I think pulling the patch in (probably the attachment to https://debbugs.gnu.org/cgi/bugreport.cgi?bug=80477#13 ) might still be the right thing to do. Not sure if it's worth the hassle, as noone else seems to be impacted yet.
