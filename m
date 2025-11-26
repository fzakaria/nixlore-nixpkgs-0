From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bstring: init at 1.0.3
Date: Wed, 26 Nov 2025 16:56:32 +0000
Message-ID: <465304.patch.d882a66eccb5@nixpkgs.nixlore.dev>
In-Reply-To: <465304@nixpkgs.nixlore.dev>
References: <465304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465304/commits/d882a66eccb515709fd39d41fccf278a73c09990
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstring/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bs/bstring/package.nix

diff --git a/pkgs/by-name/bs/bstring/package.nix b/pkgs/by-name/bs/bstring/package.nix
new file mode 100644
index 000000000000..2aa06c3b7fe1
--- /dev/null
+++ b/pkgs/by-name/bs/bstring/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bstring";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "msteinert";
+    repo = "bstring";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-efXMSRcPgo+WlOdbS1kY2PYQqSVwcsVSyU1JfsU8OOo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  meta = {
+    description = "Better String Library for C";
+    homepage = "https://github.com/msteinert/bstring";
+    changelog = "https://github.com/msteinert/bstring/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nulleric ];
+  };
+})
