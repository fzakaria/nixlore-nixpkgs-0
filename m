From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellijPlugins: move docs to wiki.nixos.org
Date: Fri, 05 Jun 2026 13:51:20 +0000
Message-ID: <525535.c4632250007@nixpkgs.nixlore.dev>
In-Reply-To: <525535@nixpkgs.nixlore.dev>
References: <525535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525535#issuecomment-4632250007
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak Hey I'm curious how one can override a plugin's version. Was attempting to do so with zjstatus so I can get a particular commit that fixes a [bug](https://github.com/dj95/zjstatus/issues/260) with widgets not being dynamically loaded; but when I tried I kept getting build errors:
```
❯ nix log /nix/store/cxnrkpccnmpv4fxr1z9s4d6my28l3y7g-zellij-plugin-zjstatus-0-unstable-2026-06-03.wasm.drv
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
cp: cannot stat '': No such file or directory
```
The override code in question:
```
    programs.zellij.plugins = with pkgs.zellijPlugins; [
      (zjstatus.overrideAttrs (oldAttrs: {
        version = "0-unstable-2026-06-03";
        src = pkgs.fetchFromGitHub {
          owner = "dj95";
          repo = "zjstatus";
          rev = "17609e498f88e674b846b844b48ad1dc545fddcf";
          hash = "sha256-/LsFGF0BAYdiVVQZ/8vjo6IXuSsYS+ueIWHN47NHEAc=";
        };

        cargoHash = "sha256-+UYNIPrRYUYwxHk227PDo5vdAqho8SMm80o7UqSdZ3g=";
      }))
    ];

```
