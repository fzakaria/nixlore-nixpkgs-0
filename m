From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy: drop
Date: Tue, 14 Jul 2026 17:13:23 +0000
Message-ID: <541881.patch.c17067226d35@nixpkgs.nixlore.dev>
In-Reply-To: <541881@nixpkgs.nixlore.dev>
References: <541881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541881/commits/c17067226d356ff7915319ae1b59e560a4bbd178
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy/package.nix | 68 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/an/ananicy/package.nix

diff --git a/pkgs/by-name/an/ananicy/package.nix b/pkgs/by-name/an/ananicy/package.nix
deleted file mode 100644
index cc23e78fa516..000000000000
--- a/pkgs/by-name/an/ananicy/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3,
-  fetchFromGitHub,
-  makeWrapper,
-  schedtool,
-  sysctl,
-  util-linux,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation {
-  pname = "ananicy";
-  version = "unstable-2023-03-21";
-
-  src = fetchFromGitHub {
-    owner = "nefelim4ag";
-    repo = "ananicy";
-    rev = "1e2cc9a62ba3b6793e59da66aa0039f89e1ad49f";
-    sha256 = "sha256-nHp47eYI36edka+cBMzayPHEflAzpgLx0VehhsyYpwI=";
-  };
-
-  patches = [
-    # https://github.com/Nefelim4ag/Ananicy/pull/437
-    # fix makefile destinations
-    (fetchpatch {
-      url = "https://github.com/Nefelim4ag/Ananicy/commit/dbda0f50670de3f249991706ef1cc107c5197a2f.patch";
-      sha256 = "sha256-vMcJxekg2QUbm253CLAv3tmo5kedSlw+/PI/LamNWwc=";
-      # only used for debian packaging. lets exclude it so the patch applies even when that file is changed
-      excludes = [ "package.sh" ];
-    })
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python3 ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "SYSCONFDIR=${placeholder "out"}/etc"
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  postInstall = ''
-    wrapProgram $out/bin/ananicy \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          schedtool
-          util-linux
-        ]
-      }
-
-    substituteInPlace $out/lib/systemd/system/ananicy.service \
-      --replace "/sbin/sysctl" "${sysctl}/bin/sysctl" \
-      --replace "/usr/bin/ananicy" "$out/bin/ananicy"
-  '';
-
-  meta = {
-    homepage = "https://github.com/Nefelim4ag/Ananicy";
-    description = "Another auto nice daemon, with community rules support";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ artturin ];
-    mainProgram = "ananicy";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1e5e6c0a8660..033b803b7cb2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -289,6 +289,7 @@ mapAliases {
   AMB-plugins = amb-plugins; # Added 2026-02-08
   amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. Its replacement, RADV, is enabled by default."; # Added 2025-09-20
   ams-lv2 = throw "'ams-lv2' has been removed due to being archived upstream."; # Added 2025-10-26
+  ananicy = throw "'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead."; # Added 2026-07-14
   android-udev-rules = throw "'android-udev-rules' has been removed due to being superseded by built-in systemd uaccess rules."; # Added 2025-10-21
   androidndkPkgs_21 = throw "androidndkPkgs_21 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_23 = throw "androidndkPkgs_23 has been removed, as it is EOL"; # Added 2025-08-09
