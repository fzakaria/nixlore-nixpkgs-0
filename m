From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gs1200-exporter: init at 2.11.12
Date: Mon, 30 Mar 2026 22:30:53 +0000
Message-ID: <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
In-Reply-To: <505127@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127/commits/3803757a2c0451c17ffdc92291a9835f20977c5b
X-GitHub-Login: DerGrumpf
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
