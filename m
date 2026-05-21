From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.21.2 -> 1.22.0
Date: Thu, 21 May 2026 22:47:15 +0000
Message-ID: <522114.c4513372673@nixpkgs.nixlore.dev>
In-Reply-To: <522114@nixpkgs.nixlore.dev>
References: <522114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522114#issuecomment-4513372673
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`imagemagick` fails to build with this PR. Upstream issue is https://github.com/ImageMagick/ImageMagick/issues/8747, and they say to try with https://github.com/strukturag/libheif/commit/ef124f9988e57a06ad6d102c236d2bb4b82aef5d, and indeed this diff fixes `libheif.tests.imagemagick`:

```diff
diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index 4fccf82503..df82b8ea78 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   dav1d,
@@ -41,6 +42,16 @@
     hash = "sha256-RsUPrzzFnyTjm2hRes78Hhs6OKovpfG8koe02eWhwWU=";
   };

+  patches = [
+    # Fixes building imagemagick. Remove on next update.
+    # https://github.com/ImageMagick/ImageMagick/issues/8747
+    (fetchpatch {
+      name = "fix-bad-pixels-type.patch";
+      url = "https://github.com/strukturag/libheif/commit/ef124f9988e57a06ad6d102c236d2bb4b82aef5d.patch";
+      hash = "sha256-7/jkzdS1rSKAlTO/ImAKnXxtr+HZsuyEFwjNTacURoc=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
```

> I hate running nixpkgs-review on such entrained packages on staging. Its extremely slow and tends to bloat my nix store. There must be a better way

I'd just build (parts of?) `.passthru.tests`. `nixpkgs-review` for such a thing is near impossible
