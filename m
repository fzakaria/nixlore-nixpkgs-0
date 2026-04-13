From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rectangle: build from source
Date: Mon, 13 Apr 2026 12:17:54 +0000
Message-ID: <509331.c4236302112@nixpkgs.nixlore.dev>
In-Reply-To: <509331@nixpkgs.nixlore.dev>
References: <509331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509331#issuecomment-4236302112
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up of: https://github.com/NixOS/nixpkgs/pull/509331#issuecomment-4236211148

Moved a lot of the bash boilerplate into nix functions, the main ones are `mkAppBundle` which takes a declarative attrset and generates all the shell for assembling a .app bundle (binary, frameworks, IB resources, localizations, plist), `mkAppPlist` for the standard macOS app plist boilerplate, and `mkFrameworkPlist` for framework plists. Both Rectangle.app and RectangleLauncher.app are just a single `mkAppBundle { ... }` call each now

The MAS Obj-C source list is nix data now too, compiled with `lib.concatMapStrings` instead of a bash for loop. Also using `lib.removeSuffix`, `lib.optionalString` `baseNameOf` etc where it makes sense

Storyboards and xibs are auto-discovered at build time with `find` instead of hardcoded `ibtool` calls, so version bumps that add new UI files should just work without having to notice and add them manually

Also added `nixLog` throughout both phases so you can easily tell what's going on during the build

The only shell helpers left are `compileIB` and `installLocalizations` since those need runtime filesystem info that can't really move to nix eval time

I hope this makes it easier!

Diff: https://github.com/NixOS/nixpkgs/compare/655e62a23471e5cc5c36acd3ce07a2a5240a8bbe..5fad8c8cf0b486c5414323f1bc94115325914554
