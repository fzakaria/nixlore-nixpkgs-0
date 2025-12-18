From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saxon: update dead src.url
Date: Thu, 18 Dec 2025 22:19:06 +0000
Message-ID: <472199.patch.4a0627748e6b@nixpkgs.nixlore.dev>
In-Reply-To: <472199@nixpkgs.nixlore.dev>
References: <472199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472199/commits/4a0627748e6b4c1363e197831628e9ea56a999b1
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/saxon/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
index d31ebccea0b6..e58506152f55 100644
--- a/pkgs/development/libraries/java/saxon/default.nix
+++ b/pkgs/development/libraries/java/saxon/default.nix
@@ -130,7 +130,9 @@ in
     pname = "saxon";
     version = "6.5.3";
     src = fetchurl {
-      url = "mirror://sourceforge/saxon/saxon${dashify version}.zip";
+      url = "mirror://sourceforge/saxon/OldFiles/${version}/saxon${
+        builtins.replaceStrings [ "." ] [ "_" ] version
+      }.zip";
       hash = "sha256-Q28wzqyUCPBJ2C3a8acdG2lmeee8GeEAgg9z8oUfvlA=";
     };
     description = "XSLT 1.0 processor";
