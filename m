From: "ChemicalCarnivore" <ChemicalCarnivore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Thu, 11 Jun 2026 19:25:22 +0000
Message-ID: <461881.c4684170505@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4684170505
X-GitHub-Login: ChemicalCarnivore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>
> Try overriding `__structuredAttrs = false;` on your machine. IIRC staging takes a while to merge onto master.
>
> On my machine it's fine.

You can run that exact beta fine? Strange, I can run everything else such as stable version fine:

> [20:08:17] [Client thread/INFO] [RenderSystem]: OpenGL 4.5 detected, enabling DSA.

Just not that. I did try and override, maybe incorrectly? Still fairly new to nix. I ended up resorting to use an llm to help me write this:
```
 polymcOverlay = final: prev:
      let
        prPkgs = import nixpkgs-polymc-pr {
          inherit system;
          config = {};
        };

        qtWrapperWorkaround =
          prPkgs.makeSetupHook { name = "wrap-qt-apps-workaround-hook"; } (
            prPkgs.writeScript "wrap-qt-apps-workaround-hook.sh" ''
              _qtWrapperArgs="''${qtWrapperArgs[*]}"
              unset qtWrapperArgs
              qtWrapperArgs="$_qtWrapperArgs"
              unset _qtWrapperArgs
            ''
          );
        in {
        polymc = (prPkgs.polymc.override {
          msaRequired = false;
        }).overrideAttrs (old: {
          nativeBuildInputs = [ qtWrapperWorkaround ] ++ (old.nativeBuildInputs or []);
          __structuredAttrs = true;
        });
      };
```
as I had a very hard time getting it to build at all otherwise. I kept getting:
```
error: Cannot build '/nix/store/bsxsalrx16p3hiy6bfpfpzv89m3bjl03-polymc.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vi9rdv7wywzmc0783kym5z8x0kj60z2x-polymc
       Last 5 log lines:
       > structuredAttrs is enabled
       > wrapping Qt applications in /nix/store/vi9rdv7wywzmc0783kym5z8x0kj60z2x-polymc/bin /nix/store/vi9rdv7wywzmc0783kym5z8x0kj60z2x-polymc/sbin /nix/store/vi9rdv7wywzmc0783kym5z8x0kj60z2x-polymc/libexec /nix/store/vi9rdv7wywzmc0783kym5z8x0kj60z2x-polymc/Applications
       > wrapping /nix/store/vi9rdv7wywzmc0783kym5z8x0kj60z2x-polymc/bin/polymc -> /nix/store/pfd1yrj2440bx1l6jfh6pxdgrgc2ffnr-polymc-unwrapped-7.0-unstable-2026-03-04/bin/polymc
       > <stdin>: In function 'main':
       > <stdin>:61:6: error: #error makeCWrapper: Unknown argument /nix/store/ip1kxiyrb3zhv27fwlmqbixb9bfkpdx4-qtbase-6.11.0-only-plugins-qml/lib/qt-6/plugins
```
