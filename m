From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] highscore-mupen64plus-rsp-hle: init at 0-unstable-2026-11-10
Date: Thu, 03 Dec 2026 17:17:07 +0000
Message-ID: <597118.patch.f10152f40949@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/f10152f40949a7a1125861db79ddb85218342fe6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../highscore-mupen64plus-rsp-hle/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-mupen64plus-rsp-hle/package.nix

diff --git a/pkgs/by-name/hi/highscore-mupen64plus-rsp-hle/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-rsp-hle/package.nix
new file mode 100644
index 000000000000..ddc968ba49a7
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-mupen64plus-rsp-hle/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  which,
+  highscore-mupen64plus-core,
+  libhighscore,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "highscore-mupen64plus-rsp-hle";
+  version = "0-unstable-2026-11-10";
+
+  src = fetchFromGitHub {
+    owner = "mupen64plus";
+    repo = "mupen64plus-rsp-hle";
+    rev = "4cdc3051efbae9cd615f5fea37c62e5ab15a1ded";
+    hash = "sha256-4uI+y2WGtky3D+T9mEGBHhlMX1lQ739EtJbyIq6FZK4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+  ];
+
+  makeFlags = [
+    "--directory=projects/unix"
+    "HOST_CPU=${stdenv.hostPlatform.parsed.cpu.name}"
+    "PREFIX=${placeholder "out"}"
+    "APIDIR=${highscore-mupen64plus-core}/include/mupen64plus"
+  ];
+
+  buildFlags = [ "all" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Mupen64Plus HLE RSP plugin built for Highscore";
+    homepage = "https://github.com/mupen64plus/mupen64plus-rsp-hle";
+    license = lib.licenses.gpl2Plus;
+    inherit (libhighscore.meta) maintainers;
+    inherit (highscore-mupen64plus-core.meta) platforms;
+  };
+}
