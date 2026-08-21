From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_replaceVarsWith:_make_pname=E2=89=88name?=
Date: Fri, 21 Aug 2026 16:18:24 +0000
Message-ID: <554845.c5372423633@nixpkgs.nixlore.dev>
In-Reply-To: <554845@nixpkgs.nixlore.dev>
References: <554845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554845#issuecomment-5372423633
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would make changing from name to pname, and setting version on some uses of replaceVarsWith produce the same binary name, which would make staging not break, if such changes were to be applied.
> 
> Can you test this? I would recommend to run diffoscope on the store path before and after.

I built `deterministic-uname`, renamed the result to result-before, then applied the following diff.
```diff
diff --git a/pkgs/by-name/de/deterministic-uname/package.nix b/pkgs/by-name/de/deterministic-uname/package.nix
index 7f20474009990b..680a73b54a19e9 100644
--- a/pkgs/by-name/de/deterministic-uname/package.nix
+++ b/pkgs/by-name/de/deterministic-uname/package.nix
@@ -10,7 +10,8 @@
 }:
 
 replaceVarsWith {
-  name = "uname";
+  pname = "uname";
+  version = lib.trivial.release;
 
   src = ./deterministic-uname.sh;
```
Rebuilt deterministic-uname, and ran `diff diff result/bin/uname result-before/bin/uname` which didn't give me any output, so I think yes?

With the change I applied to the [other PR](https://github.com/NixOS/nixpkgs/pull/545009), doing the same thing, it'd fail since after applying the change, it would generate the binary as `result/bin/uname-26.11`, which would make diff fail to run, since `result/bin/uname` doesn't exist. And apparently scripts rely on the binary name, so I think this is a better solution, although **the number version isn't saved in the store path**, which is somewhat annoying.

> I am not sure what double squiggle lines mean, probably something math.

I think it means something relating to rounding, so making it like make pname similar to name, although not sure that's the exact wording we might want to imply.
