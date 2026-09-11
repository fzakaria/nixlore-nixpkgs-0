From: "Timon" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: build binary only
Date: Fri, 11 Sep 2026 03:22:57 +0000
Message-ID: <562109.patch.0963543d4279@nixpkgs.nixlore.dev>
In-Reply-To: <562109@nixpkgs.nixlore.dev>
References: <562109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562109/commits/0963543d4279f3e99dbdeb235800b3665f1fe944
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 0ef545a39692..31ba0981bd2b 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -91,6 +91,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
   buildFeatures = [ ] ++ lib.optional withX11 "x11" ++ lib.optional withWayland "wayland";
 
+  cargoBuildFlags = [
+    "-p"
+    "rioterm"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "rioterm"
+  ];
+
   checkFlags = [
     # These build "dead" contexts, which carry the placeholder shell PID 1.
     # Dropping one sends SIGHUP to that PID, and the builder is PID 1 inside the
