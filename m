From: "randomdude16671" <randomdude16671@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sesh: 2.16.0 -> 2.17.1
Date: Fri, 01 Aug 2025 14:03:35 +0000
Message-ID: <430134.patch.38f0736da7c8@nixpkgs.nixlore.dev>
In-Reply-To: <430134@nixpkgs.nixlore.dev>
References: <430134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430134/commits/38f0736da7c8ded304a82bbb36bb12783ed2db66
X-GitHub-Login: randomdude16671
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index fc0f7f57b9f5..663827bb5d1c 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -2,20 +2,27 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  go-mockery,
   versionCheckHook,
 }:
 buildGoModule rec {
   pname = "sesh";
-  version = "2.16.0";
+  version = "2.17.1";
 
+  nativeBuildInputs = [
+    go-mockery
+  ];
   src = fetchFromGitHub {
     owner = "joshmedeski";
     repo = "sesh";
     rev = "v${version}";
-    hash = "sha256-3kD7t3lgkxrK53cL+5i9DB5w1hIYA4J/MiauLZ1Z7KQ=";
+    hash = "sha256-olt61AR/Tq8lLh65V0/+GDrWjCi9hrkNbHR9LOX7kY0=";
   };
 
-  vendorHash = "sha256-r6n0xZbOvqDU63d3WrXenvV4x81iRgpOS2h73xSlVBI=";
+  preBuild = ''
+    mockery
+  '';
+  vendorHash = "sha256-TLl8HZnsVvtx6jqusTETP0l3zTmzYmuV4NJIM958VcQ=";
 
   ldflags = [
     "-s"
