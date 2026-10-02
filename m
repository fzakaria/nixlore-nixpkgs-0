From: "JumpIn-Git" <JumpIn-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breakpad
Date: Fri, 02 Oct 2026 12:06:32 +0000
Message-ID: <569271.c5951953828@nixpkgs.nixlore.dev>
In-Reply-To: <569271@nixpkgs.nixlore.dev>
References: <569271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569271#issuecomment-5951953828
X-GitHub-Login: JumpIn-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue for me, i fixed it like so:
```nix
pkgs.noctalia-shell.override {
      noctalia-qs = pkgs.noctalia-qs.override {
        breakpad = pkgs.breakpad.overrideAttrs {
          patches = [
            ./fix-vtable-link.patch # local copy of pr patch
          ];
        };
      };
    }
```
