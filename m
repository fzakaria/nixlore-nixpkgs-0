From: "SZanko" <szanko_dev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mio: init at unstable-2023-03-03
Date: Thu, 16 Oct 2025 22:15:34 +0000
Message-ID: <452748.patch.83cec4293d4a@nixpkgs.nixlore.dev>
In-Reply-To: <452748@nixpkgs.nixlore.dev>
References: <452748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452748/commits/83cec4293d4a34e77cb254c8f1fd5ca389b65675
X-GitHub-Login: SZanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mio/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/mi/mio/package.nix

diff --git a/pkgs/by-name/mi/mio/package.nix b/pkgs/by-name/mi/mio/package.nix
new file mode 100644
index 000000000000..845408564c58
--- /dev/null
+++ b/pkgs/by-name/mi/mio/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mio";
+  version = "unstable-2023-03-03";
+
+  src = fetchFromGitHub {
+    owner = "vimpunk";
+    repo = "mio";
+    rev = "8b6b7d878c89e81614d05edca7936de41ccdd2da";
+    hash = "sha256-j/wbjyI2v/BsFz2RKi8ZxMKuT+7o5uI4I4yIkUran7I=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Cross-platform C++11 header-only library for memory mapped file IO";
+    homepage = "https://github.com/vimpunk/mio";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.szanko ];
+    platforms = lib.platforms.all;
+  };
+})
