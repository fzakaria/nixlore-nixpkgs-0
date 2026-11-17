From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] openttd-catcodec: init at 1.1
Date: Tue, 17 Nov 2026 08:36:28 +0000
Message-ID: <589395.patch.1c367ef65f19@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/1c367ef65f1913b615c4cb2645cbb3a87426424c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catcodec is an Encoder/decoder for the OpenTTD Sound Base Sets.

Homepage: https://github.com/OpenTTD/catcodec
---
 pkgs/by-name/op/openttd-catcodec/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd-catcodec/package.nix

diff --git a/pkgs/by-name/op/openttd-catcodec/package.nix b/pkgs/by-name/op/openttd-catcodec/package.nix
new file mode 100644
index 000000000000..7f08957144e5
--- /dev/null
+++ b/pkgs/by-name/op/openttd-catcodec/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openttd-catcodec";
+  version = "1.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "catcodec";
+    tag = finalAttrs.version;
+    hash = "sha256-/5P7IAiEgN4axhiFDTQZDgh0avX/zivLDgxFJ7g1yjM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    changelog = "https://github.com/OpenTTD/catcodec/blob/master/changelog.md";
+    homepage = "https://github.com/OpenTTD/catcodec";
+    description = "Encoder/decoder for OpenTTD Sound Base Sets";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.magicquark ];
+    platforms = lib.platforms.all;
+  };
+})
