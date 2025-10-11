From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] tinygettext: init at 0.1.0-unstable-2025-05-07
Date: Sat, 11 Oct 2025 19:31:19 +0000
Message-ID: <451098.patch.98f024e65ecd@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/98f024e65ecd091eda17983141cd591e3391de70
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygettext/package.nix | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinygettext/package.nix

diff --git a/pkgs/by-name/ti/tinygettext/package.nix b/pkgs/by-name/ti/tinygettext/package.nix
new file mode 100644
index 000000000000..7ea1ea0fc1b9
--- /dev/null
+++ b/pkgs/by-name/ti/tinygettext/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  tinycmmc,
+  libiconv,
+}:
+
+stdenv.mkDerivation {
+  pname = "tinygettext";
+  version = "0.1.0-unstable-2025-05-07";
+
+  src = fetchFromGitHub {
+    owner = "tinygettext";
+    repo = "tinygettext";
+    rev = "ef4164639004d7de5bf8ab28ed0e85ea521b7c5e";
+    sha256 = "sha256-if+uiVzDA3J+0HM6bVcXvm4lk82TmQmFHG4MtaxIFCk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ tinycmmc ];
+  propagatedBuildInputs = [ libiconv ];
+
+  meta = {
+    description = "A simple gettext replacement that works directly on .po files";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.zlib;
+  };
+}
