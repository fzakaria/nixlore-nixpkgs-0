From: "HeroBrine1st" <HeroBrine1st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea-oss: Generic icon for running app
Date: Wed, 20 May 2026 19:34:14 +0000
Message-ID: <513296.c4501937665@nixpkgs.nixlore.dev>
In-Reply-To: <513296@nixpkgs.nixlore.dev>
References: <513296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513296#issuecomment-4501937665
X-GitHub-Login: HeroBrine1st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the fix I use. No idea why it works, I completely forgot :P 

```nix
pkgs.jetbrains.idea-oss.overrideAttrs(old: let
  desktopItem = old.desktopItem.override(old: {
    startupWMClass = assert old.startupWMClass == "jetbrains-idea-ce"; "jetbrains-idea";
  });
in {
  installPhase = builtins.replaceStrings ["item=${old.desktopItem}"] ["item=${desktopItem}"] old.installPhase;
});
```

It *will* conflict with proprietary idea distribution. Needs a change inside IDEA itself to avoid that and I clearly recall I failed to find wmclass source in source code, and matches in output paths aren't related to that
