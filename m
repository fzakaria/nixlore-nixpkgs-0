From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rig: init at 0.7.1
Date: Tue, 04 Nov 2025 01:14:21 +0000
Message-ID: <458304.patch.6e533d5a2ed1@nixpkgs.nixlore.dev>
In-Reply-To: <458304@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304/commits/6e533d5a2ed12254bcb0b2fe4b431bd394b16e53
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renv/default.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/re/renv/default.nix

diff --git a/pkgs/by-name/re/renv/default.nix b/pkgs/by-name/re/renv/default.nix
new file mode 100644
index 000000000000..7ed211fb15be
--- /dev/null
+++ b/pkgs/by-name/re/renv/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rig";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "r-lib";
+    repo = "rig";
+    rev = "v${version}";
+    hash = "sha256-APPc76DiJL5JjZi2jfvAx/7xHawK4H1K6uxFHBYLhIE=";
+  };
+
+  cargoHash = "sha256-OXg9Xyv0L4KVQw5Gr6WRHeh4K6ozmj2//FPXVYaMhgU=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreFoundation
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "The R Installation Manager";
+    homepage = "https://github.com/r-lib/rig";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giang ];
+    mainProgram = "rig";
+  };
+}
