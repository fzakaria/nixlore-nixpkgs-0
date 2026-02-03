From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.merkuro: Default binary is wrong
Date: Tue, 03 Feb 2026 12:53:26 +0000
Message-ID: <486543.c3841140803@nixpkgs.nixlore.dev>
In-Reply-To: <486543@nixpkgs.nixlore.dev>
References: <486543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486543#issuecomment-3841140803
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended behaviour. `kdePackages.merkuro` provides three binaries, none of which are the "default" for the package, so `mainProgram` is unset. As a fallback, `nix run` will run `${drv}/bin/${drv.pname}`, which in this case is a path that does not exist.

As a workaround, please use `nix shell nixpkgs#kdePackages.merkuro --command merkuro-{calendar,contact,mail}` to run the correct binary directly.

CC @NixOS/qt-kde. While lacking `mainProgram` isn't an issue, it may be more ergonomic to have aliases like such:
```nix
genAttrs [ "merkuro-calendar" "merkuro-contact" "merkuro-mail" ] (
  name:
  merkuro.overrideAttrs (oldAttrs: {
    meta = oldAttrs.meta // {
      mainProgram = name;
    };
  })
)
```
Happy to PR if such aliases are wanted.
