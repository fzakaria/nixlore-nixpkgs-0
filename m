From: "MGross21" <MGross21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: fails to launch "Cannot find module 'discord_desktop_core'"
Date: Tue, 24 Nov 2026 22:34:34 +0000
Message-ID: <587050.c7146394872@nixpkgs.nixlore.dev>
In-Reply-To: <587050@nixpkgs.nixlore.dev>
References: <587050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587050#issuecomment-7146394872
X-GitHub-Login: MGross21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PTB (1.0.226) and Development (1.0.1025) crash with the same error. Stable (1.0.168) is unaffected. Tested on 2786a2a with a clean profile.

The new hosts only load local modules when `build_info.json` sets `disableUpdater` and `localModulesRoot` (see `registerLocalModulePaths` in `app.asar`). Adding both fixes all three, and stable still starts with them set:

```nix
pkgs.discord-canary.override {
  unwrappedDiscord = pkgs.discord-canary.unwrappedDiscord.overrideAttrs (old: {
    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
    postInstall = (old.postInstall or "") + ''
      for app in $out/opt/*/; do
        jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
          "$app/resources/build_info.json" > build_info.json
        install -m444 build_info.json "$app/resources/build_info.json"
      done
    '';
  });
}
```

Investigated with help from Claude Code; results verified locally.
