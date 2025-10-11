From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] logmich: init at 0.1.0-unstable-2025-07-21
Date: Sat, 11 Oct 2025 19:31:13 +0000
Message-ID: <451098.patch.0303b0a748ae@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/0303b0a748aecb90ae38ccdd594a120db2e7625b
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logmich/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/lo/logmich/package.nix

diff --git a/pkgs/by-name/lo/logmich/package.nix b/pkgs/by-name/lo/logmich/package.nix
new file mode 100644
index 000000000000..b334e503b549
--- /dev/null
+++ b/pkgs/by-name/lo/logmich/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  tinycmmc,
+  fmt,
+}:
+
+stdenv.mkDerivation {
+  pname = "logmich";
+  version = "0.1.0-unstable-2025-07-21";
+
+  src = fetchFromGitHub {
+    owner = "logmich";
+    repo = "logmich";
+    rev = "c73c7b7d6cd050d1bcc42d522ce80a2eb86da5c8";
+    sha256 = "sha256-e8k/ZzPAfLgNF30wmXHDX5ovK/msTH6sgzxWKzZhtOY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ tinycmmc ];
+  propagatedBuildInputs = [ fmt ];
+
+  meta = {
+    description = "A trivial logging library";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.zlib;
+  };
+}
