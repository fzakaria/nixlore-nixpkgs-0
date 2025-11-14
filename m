From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] cataclysm.the-last-generation: init at 1.0-2025-11-06-0503
Date: Fri, 14 Nov 2025 20:45:36 +0000
Message-ID: <461699.patch.76f12eb1a1f3@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/76f12eb1a1f3fec0edfeda4973d156de62ba7ae7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix     |  1 +
 pkgs/games/cataclysm-dda/tlg/default.nix | 32 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/games/cataclysm-dda/tlg/default.nix

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 19fec80e7a80..a450de4a1026 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -26,6 +26,7 @@ lib.makeScope newScope (
 
     # Forks
     bright-nights = callPackage ./bn { };
+    the-last-generation = callPackage ./tlg { };
 
     # Utilities
     mkCataclysm = callPackage ./mkCataclysm.nix { };
diff --git a/pkgs/games/cataclysm-dda/tlg/default.nix b/pkgs/games/cataclysm-dda/tlg/default.nix
new file mode 100644
index 000000000000..d084189bd39b
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/tlg/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  mkCataclysm,
+  fetchFromGitHub,
+}:
+mkCataclysm (finalAttrs: {
+  pname = "cataclysm-the-last-generation";
+  version = "1.0-2025-11-06-0503";
+
+  src = fetchFromGitHub {
+    owner = "Cataclysm-TLG";
+    repo = "Cataclysm-TLG";
+    tag = "cataclysm-tlg-${finalAttrs.version}";
+    hash = "sha256-8gwa3gx+PlJ7Yvdkv9j+qrn/KiXooiGM6KW2Xgr1xHs=";
+  };
+
+  postPatch = ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace-fail "screenshots" ""
+  '';
+
+  useCmake = true;
+  cmakeFlags = [
+    (lib.cmakeFeature "GIT_VERSION" finalAttrs.version)
+  ];
+
+  meta = {
+    homepage = "https://github.com/Cataclysm-TLG/Cataclysm-TLG/";
+    changelog = "https://github.com/Cataclysm-TLG/Cataclysm-TLG/releases/tag/cataclysm-tlg-${finalAttrs.version}";
+    description = "single-player turn-based postapocalyptic survival game based on the all-time classic Cataclysm: Dark Days Ahead";
+  };
+})
