From: "what-the-functor" <what-the-functor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 17:16:15 +0000
Message-ID: <488689.c3885811713@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3885811713
X-GitHub-Login: what-the-functor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou, @ja14000, oops it looks like I left out some relevant context about where I add the overlay.

I add the overlay to the `overlays` list in the `nixpkgs`. Here's an example from my flake; note, the `pkgsFor` function isn't necessary  for this to work, I just use that to abstract `system`.

```nix
pkgsFor =
        system:
        import nixpkgs {
          inherit system;
          overlays = [
            emacs-overlay.overlays.package
            (import ./overlays/emacs-macos-icon.nix)
            (import ./overlays/claude-code-acp.nix)
            # fix inetutils build
            (self: super: {
              inetutils = super.inetutils.overrideAttrs (attrs: rec {
                version = "2.6";
                src = super.fetchurl {
                  url = "mirror://gnu/${attrs.pname}/${attrs.pname}-${version}.tar.xz";
                  hash = "sha256-aL7b/q9z99hr4qfZm8+9QJPYKfUncIk5Ga4XTAsjV8o=";
                };
              });
            })
            metals.overlays.default
          ];
          config = {
            allowUnfree = true;
          };
        };
```
