From: "Marker06" <linuxenjoyerFI@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] extract-xiso: init at 202505152050
Date: Sat, 28 Mar 2026 05:43:55 +0000
Message-ID: <504292.patch.47f8355c8a0b@nixpkgs.nixlore.dev>
In-Reply-To: <504292@nixpkgs.nixlore.dev>
References: <504292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504292/commits/47f8355c8a0b2e4084f89c581e12bd8971676cdd
X-GitHub-Login: Marker06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extract-xiso/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ex/extract-xiso/package.nix

diff --git a/pkgs/by-name/ex/extract-xiso/package.nix b/pkgs/by-name/ex/extract-xiso/package.nix
new file mode 100644
index 000000000000..c8b6f4bea091
--- /dev/null
+++ b/pkgs/by-name/ex/extract-xiso/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "extract-xiso";
+  version = "202505152050";
+
+  src = fetchFromGitHub {
+    owner = "XboxDev";
+    repo = "extract-xiso";
+    tag = "build-${finalAttrs.version}";
+    hash = "sha256-KZxnS63MhpmzwxCPFi+op5l/vM6P9GYc+SXmNFmEyc8=";
+  };
+
+  buildInputs = [ cmake ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Command line utility created by in to allow the creation, modification, and extraction of XISOs (Xbox ISOs)";
+    homepage = "https://github.com/XboxDev/extract-xiso";
+    license = lib.licenses.bsdOriginal;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      Marker06
+    ];
+  };
+
+})
