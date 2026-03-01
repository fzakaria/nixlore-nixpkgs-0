From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-zlib: disable tests
Date: Sun, 01 Mar 2026 19:04:33 +0000
Message-ID: <494567.c3980793363@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567#issuecomment-3980793363
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it matters for `guile-zlib` because right before last `staging-next` (https://github.com/NixOS/nixpkgs/pull/488406) merge (on 8011f7ddcb2cded6007d3d27de69bbeef2597071) all of these things build fine and `guile` was already on `3.0.11`.

The only relevant thing that changed during that `staging` cycle is `zlib` in https://github.com/NixOS/nixpkgs/pull/476830 (https://github.com/NixOS/nixpkgs/commit/ff59162e8205c085455b4863d8b871515cbf1bfd)
And revert of https://github.com/NixOS/nixpkgs/commit/ff59162e8205c085455b4863d8b871515cbf1bfd on current `master` (d3ea5d7a12ead04a25733c8382dca070c511279b) fixes it - tests pass, `guix` builds. Thought revert is a stdenv rebuild.

So it seems to be a matter of figuring out how `guile-zlib` finds/uses `zlib` and how to fix it after that change.
https://github.com/NixOS/nixpkgs/pull/490608 (that is only in `staging` atm) may be relevant too.

---

This also seems to work, thought not sure why or if that is a "proper" solution:
```diff
diff --git a/pkgs/by-name/gu/guile-zlib/package.nix b/pkgs/by-name/gu/guile-zlib/package.nix
index 3815bb8b52..708668b705 100644
--- a/pkgs/by-name/gu/guile-zlib/package.nix
+++ b/pkgs/by-name/gu/guile-zlib/package.nix
@@ -29,7 +29,7 @@
     texinfo
   ];
   buildInputs = [ guile ];
-  propagatedBuildInputs = [ zlib ];
+  propagatedBuildInputs = [ (zlib.override { static = false; }) ];
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

   doCheck = true;
```

Similar to https://github.com/NixOS/nixpkgs/pull/493695
