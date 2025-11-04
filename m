From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 20:09:59 +0000
Message-ID: <457963.r3418472570@nixpkgs.nixlore.dev>
In-Reply-To: <457963@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#pullrequestreview-3418472570
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Required for it to build on darwin:
```patch
diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
index 17e9942be237..58bb0e5ad2f0 100644
--- a/pkgs/by-name/jo/joplin-cli/package.nix
+++ b/pkgs/by-name/jo/joplin-cli/package.nix
@@ -8,6 +8,9 @@
   pkg-config,
   libsecret,
   rsync,
+  xcbuild,
+  buildPackages,
+  clang_20,
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "laurent22";
     repo = "joplin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nWQa+/UJIjCsK0a5IimqcBnD2hrjUHTVdrzb5QKBevw=";
+    postFetch = ''
+      # there's a file with a weird name that causes a hash mismatch on darwin
+      rm $out/packages/app-cli/tests/support/photo*
+    '';
+    hash = "sha256-p9MY7E0qa7LcXBpGs/DmX2A2jXQoOPYiRo/nEzkkQd0=";
   };

   missingHashes = ./missing-hashes.json;
@@ -36,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     libsecret
     rsync
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    buildPackages.cctools
+    clang_20 # clang_21 breaks keytar, sqlite
   ];

   buildInputs = [
```
