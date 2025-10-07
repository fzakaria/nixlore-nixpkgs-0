From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kuba-zip: init at 0.3.5
Date: Tue, 07 Oct 2025 16:18:29 +0000
Message-ID: <449554.patch.08a4a7f8f038@nixpkgs.nixlore.dev>
In-Reply-To: <449554@nixpkgs.nixlore.dev>
References: <449554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449554/commits/08a4a7f8f038ab4fea8feaeee135971bd559701d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuba-zip/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ku/kuba-zip/package.nix

diff --git a/pkgs/by-name/ku/kuba-zip/package.nix b/pkgs/by-name/ku/kuba-zip/package.nix
new file mode 100644
index 000000000000..f0065d474943
--- /dev/null
+++ b/pkgs/by-name/ku/kuba-zip/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zip";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "kuba--";
+    repo = "zip";
+    rev = "v${version}";
+    hash = "sha256-wNkIYuwwXo7v3vNaOnRZt1tcd0RGjDvCUqDGdvJzVdo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "A portable, simple zip library written in C";
+    homepage = "https://github.com/kuba--/zip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    # OSX/Linux/Windows/Android/iOS
+    platforms = lib.platforms.all;
+  };
+}
