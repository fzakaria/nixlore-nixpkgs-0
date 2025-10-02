From: "Overloader" <overloader@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flow-state: init at 1.0.1
Date: Thu, 02 Oct 2025 14:35:48 +0000
Message-ID: <448001.patch.8d3987e76454@nixpkgs.nixlore.dev>
In-Reply-To: <448001@nixpkgs.nixlore.dev>
References: <448001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448001/commits/8d3987e76454097a158993aef7a931bff29bb509
X-GitHub-Login: Overloader6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow-state/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/fl/flow-state/package.nix

diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
new file mode 100644
index 000000000000..c814cf26b4ee
--- /dev/null
+++ b/pkgs/by-name/fl/flow-state/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "flow_state";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Stan-breaks";
+    repo = pname;
+    rev = "v1.0.3";
+    hash = "sha256-7j8W370lr/QaLL+T7N/2SlcrPe+dTW5zlNPL7+U/Vog=";
+  };
+
+  cargoHash = "sha256-IY4Kd43zLIGRjQbkeZddl6ayRv997HuSKV1DKI8Z6BY=";
+
+  meta = with lib; {
+    description = "A terminal-based habit tracker designed for neurodivergent users";
+    mainProgram = "flow_state";
+    homepage = "https://github.com/Stan-breaks/flow_state";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [
+      overloader
+    ];
+  };
+}
