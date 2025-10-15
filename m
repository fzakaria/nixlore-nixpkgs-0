From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtsfmt: init at 0.5.0
Date: Wed, 15 Oct 2025 11:34:31 +0000
Message-ID: <452221.patch.8011ba8356d1@nixpkgs.nixlore.dev>
In-Reply-To: <452221@nixpkgs.nixlore.dev>
References: <452221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452221/commits/8011ba8356d1727c7707f85534ecae9e479b12d7
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtsfmt/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/dt/dtsfmt/package.nix

diff --git a/pkgs/by-name/dt/dtsfmt/package.nix b/pkgs/by-name/dt/dtsfmt/package.nix
new file mode 100644
index 000000000000..21a8549f260c
--- /dev/null
+++ b/pkgs/by-name/dt/dtsfmt/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dtsfmt";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "mskelton";
+    repo = "dtsfmt";
+    rev = "v${version}";
+    hash = "sha256-abNHciHBhJtRfkp7nqMtTw7xIqehPZsRXa6fVnPGeJw=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-VCI4qHOpN9xRTHuoE7/+Ybbg0eAmeDD4lNoUQZxJiAE=";
+
+  meta = {
+    description = "Auto formatter for device tree files";
+    homepage = "https://github.com/mskelton/dtsfmt";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "dtsfmt";
+  };
+}
