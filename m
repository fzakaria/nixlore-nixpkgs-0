From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] joltphysics: init at 5.6.0
Date: Thu, 05 Nov 2026 03:48:41 +0000
Message-ID: <583448.patch.30fe892424b3@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/30fe892424b3cb7625d9dfefdb4107ca30df2dcb
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-physics/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/jo/jolt-physics/package.nix

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
new file mode 100644
index 000000000000..ccaa6e420a84
--- /dev/null
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  nix-update-script,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jolt-physics";
+  version = "5.6.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jrouwe";
+    repo = "JoltPhysics";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-igPNGwYtXjR2BXKD20/uzfn7x7JwBdbVjMQIk957+TU=";
+  };
+
+  cmakeDir = "../Build";
+  cmakeBuildDir = "builddir"; # avoid case-insensitive conflict with ./Build
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A multi core friendly rigid body physics and collision detection library.";
+    homepage = "https://github.com/jrouwe/JoltPhysics";
+    changelog = "https://github.com/jrouwe/JoltPhysics/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amarshall ];
+    platforms = lib.platforms.unix;
+  };
+})
