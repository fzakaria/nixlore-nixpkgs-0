From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gopro-tool: add passthru.tests
Date: Sat, 31 Jan 2026 17:39:59 +0000
Message-ID: <485675.patch.db5fa7acafcb@nixpkgs.nixlore.dev>
In-Reply-To: <485675@nixpkgs.nixlore.dev>
References: <485675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485675/commits/db5fa7acafcbe7835f10ffcac683fab888cedf52
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopro-tool/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/gopro-tool/package.nix b/pkgs/by-name/go/gopro-tool/package.nix
index e7b53ca984c9..8f9f7306300d 100644
--- a/pkgs/by-name/go/gopro-tool/package.nix
+++ b/pkgs/by-name/go/gopro-tool/package.nix
@@ -10,6 +10,7 @@
   }),
   jq,
   x264,
+  nixosTests,
 }:
 
 stdenv.mkDerivation {
@@ -43,6 +44,10 @@ stdenv.mkDerivation {
       }
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) gopro-tool;
+  };
+
   meta = {
     description = "Tool to control GoPro webcam mode in Linux (requires v4l2loopback kernel module and a firewall rule)";
     license = lib.licenses.bsd3;
