From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] gleam: 1.18.1-> 1.19.2
Date: Tue, 13 Oct 2026 18:27:47 +0000
Message-ID: <573704.c6152375387@nixpkgs.nixlore.dev>
In-Reply-To: <573704@nixpkgs.nixlore.dev>
References: <573704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573704#issuecomment-6152375387
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume we'll need a newer rust for this given the failure. Assuming it's 1.98 you can modify to: 

```diff
diff --git i/pkgs/by-name/gl/gleam/package.nix w/pkgs/by-name/gl/gleam/package.nix
index 6b13d0c75c91..43bc591a2a1d 100644
--- i/pkgs/by-name/gl/gleam/package.nix
+++ w/pkgs/by-name/gl/gleam/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPlatform,
+  rustPackages_1_98,
 
   fetchFromGitHub,
   git,
@@ -15,7 +15,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_98.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
   version = "1.19.2";
```

This can be another commit, or you can squash into one of the cherry-picks. The CI check will post a scary comment regardless since it is checking for clean cherry-picks only, but I can dismiss it.

Otherwise, you did this exactly right. :)
