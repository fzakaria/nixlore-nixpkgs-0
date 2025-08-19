From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix `finalAttrs.doCheck` by explicitly setting doCheck to the conditional in mkDerivation
Date: Tue, 19 Aug 2025 19:05:08 +0000
Message-ID: <434550.c3201899713@nixpkgs.nixlore.dev>
In-Reply-To: <434550@nixpkgs.nixlore.dev>
References: <434550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434550#issuecomment-3201899713
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By conditional `outputs`, do you mean entries in `outputs` which depend on `finalAttrs` or something else?

There's a few attrs where a `finalAttrs.finalPackage....` conditional can't be used because it'll cause `infinite recursion`, IIRC for example the env attrset(`env = lib.optional finalAttrs.finalPackage...`)

> I’m not sure I understand it either. Is removal referring to `doCheck` (so tests would happen so long as `canExecute`) or the whole line (so `doCheck'` is gone and `doCheck` is used directly

Removal of the `doCheck'` internal conditional

> At any rate, if `doCheck = true` is an anti-pattern and people should be using the (far less ergonomic) `canExecute` pattern, is there a way to prevent usage of the anti-pattern or make it easier to do the right thing?

It can't be seen during eval so it would have to be a lint.
