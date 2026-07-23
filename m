From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] cosmic-sound-theme: init at 1.4.0
Date: Thu, 23 Jul 2026 02:47:49 +0000
Message-ID: <544750.patch.cd1d5a98b603@nixpkgs.nixlore.dev>
In-Reply-To: <544750@nixpkgs.nixlore.dev>
References: <544750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544750/commits/cd1d5a98b603498fe87ff28da06f04cdc5c9146e
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/co/cosmic-sound-theme/package.nix | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-sound-theme/package.nix

diff --git a/pkgs/by-name/co/cosmic-sound-theme/package.nix b/pkgs/by-name/co/cosmic-sound-theme/package.nix
new file mode 100644
index 000000000000..aec1793f0d3b
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-sound-theme/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  nixosTests,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cosmic-sound-theme";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-sound-theme";
+    tag = "epoch-${finalAttrs.version}";
+    sha256 = "sha256-hFWTn73SutdOZGbhkcsBR1TNabB+IOrxRndwXaikqN8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  passthru = {
+    tests = {
+      inherit (nixosTests)
+        cosmic
+        cosmic-autologin
+        cosmic-noxwayland
+        cosmic-autologin-noxwayland
+        ;
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "epoch-(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "System76 COSMIC Sound Theme";
+    homepage = "https://github.com/pop-os/cosmic-sound-theme";
+    license = lib.licenses.cc-by-sa-40;
+    teams = [ lib.teams.cosmic ];
+    platforms = lib.platforms.linux;
+  };
+})
