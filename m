From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] service-wrapper: set pname and version
Date: Mon, 09 Feb 2026 10:11:43 +0000
Message-ID: <488682.patch.e2b5c061444b@nixpkgs.nixlore.dev>
In-Reply-To: <488682@nixpkgs.nixlore.dev>
References: <488682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488682/commits/e2b5c061444be5053246d3caaea97f077778e5a4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/service-wrapper/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/service-wrapper/package.nix b/pkgs/by-name/se/service-wrapper/package.nix
index 8a32f5406216..8acb96996c40 100644
--- a/pkgs/by-name/se/service-wrapper/package.nix
+++ b/pkgs/by-name/se/service-wrapper/package.nix
@@ -7,11 +7,13 @@
 }:
 
 let
-  name = "service-wrapper-${version}";
+  pname = "service-wrapper";
   version = "19.04"; # Akin to Ubuntu Release
 in
-runCommand name
+runCommand "${pname}-${version}"
   {
+    inherit pname version;
+
     script = replaceVarsWith {
       src = ./service-wrapper.sh;
       isExecutable = true;
