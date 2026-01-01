From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tlp: add tlp-pd to passthru.tests to catch breakage
Date: Thu, 01 Jan 2026 12:58:29 +0000
Message-ID: <475894.patch.275e96ecd406@nixpkgs.nixlore.dev>
In-Reply-To: <475894@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894/commits/275e96ecd406b5339f8a08fbf0f60cafe09f4b28
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index b0309997542a..2036bb4af2b5 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -24,6 +24,7 @@
   # RDW only works with NetworkManager, and thus is optional with default off
   enableRDW ? false,
   networkmanager,
+  tlp-pd,
 }:
 stdenv.mkDerivation rec {
   pname = "tlp";
@@ -136,6 +137,10 @@ stdenv.mkDerivation rec {
       rm -rf $out/share/metainfo
     '';
 
+  passthru.tests = {
+    inherit tlp-pd;
+  };
+
   meta = {
     description = "Advanced Power Management for Linux";
     homepage = "https://linrunner.de/en/tlp/docs/tlp-linux-advanced-power-management.html";
