From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reprepro: init at 5.4.7
Date: Thu, 14 Aug 2025 03:11:01 +0000
Message-ID: <433545.patch.e102e8f63bc8@nixpkgs.nixlore.dev>
In-Reply-To: <433545@nixpkgs.nixlore.dev>
References: <433545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433545/commits/e102e8f63bc81ad5189bf380fdeb72e942c29c23
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/by-name/re/reprepro/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/re/reprepro/package.nix

diff --git a/pkgs/by-name/re/reprepro/package.nix b/pkgs/by-name/re/reprepro/package.nix
new file mode 100644
index 000000000000..fdc17da02cf3
--- /dev/null
+++ b/pkgs/by-name/re/reprepro/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  versionCheckHook,
+  nix-update-script,
+  bzip2,
+  db,
+  gpgme,
+  libarchive,
+  xz,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reprepro";
+  version = "5.4.7";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "reprepro";
+    tag = "reprepro-${finalAttrs.version}";
+    hash = "sha256-bGfVWOmcXvaE+t9jiZFrnaUTKVPJqGqbPFyThhKK8gQ=";
+  };
+
+  buildInputs = [
+    bzip2
+    db
+    gpgme
+    libarchive
+    xz
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://salsa.debian.org/debian/reprepro/";
+    description = "Debian package repository producer";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ baloo ];
+    platforms = lib.platforms.all;
+    mainProgram = "reprepro";
+  };
+})
