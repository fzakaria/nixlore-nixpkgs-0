From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Sat, 03 Jan 2026 10:38:35 +0000
Message-ID: <476278.c3706963884@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3706963884
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second part (`testsuite`) should be from gcc15 update and probably related to this:
https://github.com/jtv/libpqxx/issues/1015

If you read full logs, output from tests should have something about "double free"
Running with asan can get full trace (iirc disabling `detect_leaks` is needed because asan just stops on that otherwise):
```diff
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 0732c6deff..d5e093016c 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -217,6 +217,10 @@

   env = {
     OPENLDAP_ROOT = openldap;
+    ASAN_OPTIONS = "detect_leaks=0";
+    NIX_CFLAGS_COMPILE = toString [
+      "-fsanitize=address"
+    ];
   };

   shellHook = ''
```
Changing `stdenv` to `gcc14Stdenv` on either `hydra` or `libpqxx` makes this issue go away (`testsuite` passes, `perlcritic` still fails as it seems unrelated).
