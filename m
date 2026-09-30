From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] boost: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:45 +0000
Message-ID: <568700.patch.96ef5ff54514@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/96ef5ff545140c6fcfdbd5536e1697affd3f287b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 2c43d778f60f..0d98ca85c596 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -320,6 +320,12 @@ stdenv.mkDerivation {
     badPlatforms = [ lib.systems.inspect.patterns.isMips64n32 ];
     broken =
       enableNumpy && lib.versionOlder version "1.86" && lib.versionAtLeast python.pkgs.numpy.version "2";
+    identifiers.cpeParts = {
+      vendor = "boost";
+      product = "boost";
+      inherit version;
+      update = "*";
+    };
   };
 
   passthru = {
