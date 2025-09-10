From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-desktop: 3.4.10 -> 3.4.12
Date: Wed, 10 Sep 2025 11:14:13 +0000
Message-ID: <441675.r3205668408@nixpkgs.nixlore.dev>
In-Reply-To: <441675@nixpkgs.nixlore.dev>
References: <441675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441675#pullrequestreview-3205668408
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add a commit to pin electron to v35:
```diff
diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 0c4946e08fc4..67fd4ddf83e2 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron,
+  electron_35,
   xcbuild,
   buildPackages,
   callPackage,
@@ -22,6 +22,7 @@
 }:
 
 let
+  electron = electron_35;
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
```

This should fix #440567 now. For reference, my comment over there: https://github.com/NixOS/nixpkgs/issues/440567#issuecomment-3274474767
