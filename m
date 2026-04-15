From: "MCB-SMART-BOY" <mcb2720838051@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neve: init at 1.0.0
Date: Wed, 15 Apr 2026 13:12:20 +0000
Message-ID: <510298.patch.bb095dc4694f@nixpkgs.nixlore.dev>
In-Reply-To: <510298@nixpkgs.nixlore.dev>
References: <510298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510298/commits/bb095dc4694f9f0ad53d399a14b3414fa7191d1f
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neve/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ne/neve/package.nix

diff --git a/pkgs/by-name/ne/neve/package.nix b/pkgs/by-name/ne/neve/package.nix
new file mode 100644
index 000000000000..bf687926d055
--- /dev/null
+++ b/pkgs/by-name/ne/neve/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "neve";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "MCB-SMART-BOY";
+    repo = "Neve";
+    rev = "v${version}";
+    hash = "sha256-ICqAkj7JbQhnJ8U7kYs4EaA7k8hBVP0ZSqc9rWZrzhY=";
+  };
+
+  cargoHash = "sha256-c5SwgLMHEuXoR11QACUHnMy9paQsNFXLcoVQfXdrLQo=";
+
+  cargoBuildFlags = [ "--package" "neve" ];
+  cargoTestFlags = [ "--package" "neve" ];
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Pure functional language for system configuration and package management";
+    homepage = "https://github.com/MCB-SMART-BOY/Neve";
+    license = licenses.mpl20;
+    mainProgram = "neve";
+    platforms = platforms.unix;
+  };
+}
