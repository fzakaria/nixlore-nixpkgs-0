From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: Fix compilation issues
Date: Thu, 01 Oct 2026 17:26:48 +0000
Message-ID: <569012.c5936807412@nixpkgs.nixlore.dev>
In-Reply-To: <569012@nixpkgs.nixlore.dev>
References: <569012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569012#issuecomment-5936807412
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using the `.patch` file, we could just pin `boost` for now.
```patch
diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index f8c55066f9e1..0921eb237a00 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -25,7 +25,7 @@
   proj,

   antlr4_13,
-  boost,
+  boost189,
   gdal,
   gtkmm3,
   libmysqlconnectorcpp,
@@ -44,6 +44,7 @@ let
   mysql = mysql84.client;
   gdal' = gdal.override { libmysqlclient = mysql; };
   antlr = antlr4_13;
+  boost = boost189;

   # for some reason the package doesn't build with swig 4.3.0
   swig' = swig.overrideAttrs (prevAttrs: {
```

The next version of MySQL Workbench has, (IMO unfortunately), moved over to using Electron, so I'll need to take a look at reworking the derivation, but until then, just pinning `boost` should be enough.
