From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgx: 0.9.0 -> 0.10.1, enable PCRE2 engine
Date: Thu, 09 Apr 2026 01:16:19 +0000
Message-ID: <507358.c4210789216@nixpkgs.nixlore.dev>
In-Reply-To: <507358@nixpkgs.nixlore.dev>
References: <507358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507358#issuecomment-4210789216
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should remove it, we do not care for this check since we build against 10.46
```patch
diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index 0b3bc2f59948..bd4f035fb691 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pcre2,
+  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -16,6 +17,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-kZflhaccz/CPaXG6xtr9TteAf6zpxh4tnxA7asbnJYo=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "revert-PCRE2-10-45-detection.patch";
+      url = "https://github.com/brevity1swos/rgx/commit/cb76117371beeb70cf6ed24d056b23ce2debc33b.patch";
+      hash = "sha256-EcoNf5GYav/knmlSdHjbokLXKOb4xdO0wRiXW/OcNRk=";
+      revert = true;
+    })
+  ];
+
   cargoHash = "sha256-fzBVaN+nVv/H36m2uVwrudH3u4f63x7g7LuV0XQu6ns=";
 
   buildInputs = [ pcre2 ];
```
