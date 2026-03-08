From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zulu: add outputs to drv
Date: Sun, 08 Mar 2026 10:06:59 +0000
Message-ID: <497855.patch.b186c78862d7@nixpkgs.nixlore.dev>
In-Reply-To: <497855@nixpkgs.nixlore.dev>
References: <497855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497855/commits/b186c78862d7e4ddba1b81f683826632018f9f1d
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for jetbrains jdk to pass the post fixup phase
---
 pkgs/development/compilers/zulu/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index f7fcff839b1c..000cf15d5c99 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -82,6 +82,13 @@ let
     __structuredAttrs = true;
     strictDeps = true;
 
+    outputs = [
+      "out"
+    ]
+    ++ lib.optionals (lib.versionOlder dist.jdkVersion "11") [
+      "jre"
+    ];
+
     src = fetchurl {
       url = "https://cdn.azul.com/zulu/bin/zulu${dist.zuluVersion}-${javaPackage}${dist.jdkVersion}-${platform}_${arch}.tar.gz";
       inherit (dist) hash;
