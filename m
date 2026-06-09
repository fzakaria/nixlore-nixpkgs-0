From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] gs1200-exporter: init at 2.11.12
Date: Tue, 09 Jun 2026 00:29:29 +0000
Message-ID: <529715.patch.2804d8ca3aaf@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/2804d8ca3aaf2128a5a3eefc526de32940ea90e0
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gs1200-exporter/package.nix | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gs/gs1200-exporter/package.nix

diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
new file mode 100644
index 000000000000..bbbec26d705a
--- /dev/null
+++ b/pkgs/by-name/gs/gs1200-exporter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+buildGoModule rec {
+  pname = "gs1200-exporter";
+  version = "2.11.12";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "robinelfrink";
+    repo = "gs1200-exporter";
+    tag = "v${version}";
+    hash = "sha256-8s2VgaqYXp9PN2oNU/sWpjQjDPSWolbWEVSZcx9Lh3M=";
+  };
+  vendorHash = "sha256-204bFaywOolKVNoeH/w72Ba1PYAVgQawEmlaEXgRaRY=";
+  passthru.tests = {
+    inherit (nixosTests) gs1200-exporter;
+  };
+  meta = {
+    description = "Prometheus exporter for Zyxel GS1200 switches";
+    homepage = "https://github.com/robinelfrink/gs1200-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ DerGrumpf ];
+    mainProgram = "gs1200-exporter";
+  };
+}
