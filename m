From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.47.2->0.47.4
Date: Sun, 14 Jun 2026 03:34:04 +0000
Message-ID: <531311.c4700587908@nixpkgs.nixlore.dev>
In-Reply-To: <531311@nixpkgs.nixlore.dev>
References: <531311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531311#issuecomment-4700587908
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check https://github.com/kovidgoyal/kitty/issues/10144
```diff
From 1c587eeddf51fe20dcbfe2dd23401c062f54c3df Mon Sep 17 00:00:00 2001
From: ElXreno <elxreno@gmail.com>
Date: Sun, 14 Jun 2026 06:04:45 +0300
Subject: [PATCH] kitty: fix shrunken color emoji rendering

---
 pkgs/by-name/ki/kitty/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index a62564126e39..4906eeef9629 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python3Packages,
   libunistring,
   harfbuzz,
@@ -142,6 +143,14 @@ buildPythonApplication rec {
     # OSError: master_fd is in error condition
     ./disable-test_ssh_bootstrap_with_different_launchers.patch
 
+    # Revert the commit that shrinks fixed-size color emoji to a dot.
+    # https://github.com/kovidgoyal/kitty/issues/10144
+    (fetchpatch {
+      url = "https://github.com/kovidgoyal/kitty/commit/ee937bdd1b86a23df4bc1698f01128ea979b753c.patch";
+      revert = true;
+      hash = "sha256-oL70Vui9Lmw0omHpLnCebkoZw7HHBOXeBtLMCDSGH4w=";
+    })
+
   ];
 
   hardeningDisable = [
--
```
