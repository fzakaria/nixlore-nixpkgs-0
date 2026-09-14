From: "rem719" <christianonicolas746@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wmclock: init at 1.0.16
Date: Mon, 14 Sep 2026 17:36:51 +0000
Message-ID: <563278.patch.fc03ef35b85c@nixpkgs.nixlore.dev>
In-Reply-To: <563278@nixpkgs.nixlore.dev>
References: <563278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563278/commits/fc03ef35b85c8b1b0af89252a010c1e3b126dbb2
X-GitHub-Login: rem719
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  8 +++---
 pkgs/by-name/wm/wmclock/package.nix | 40 +++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/wm/wmclock/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dcd78fe2e527..603d8d513fff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24538,10 +24538,10 @@
     matrix = "@reylak:unredacted.org";
   };
   rem719 = {
-  github = "rem719";
-  githubId = 61773995;
-  name = "Christiano Nicholas";
- };
+    github = "rem719";
+    githubId = 61773995;
+    name = "Christiano Nicholas";
+  };
   rgnns = {
     email = "jglievano@gmail.com";
     github = "rgnns";
diff --git a/pkgs/by-name/wm/wmclock/package.nix b/pkgs/by-name/wm/wmclock/package.nix
new file mode 100644
index 000000000000..4b2f57caf52c
--- /dev/null
+++ b/pkgs/by-name/wm/wmclock/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  pkg-config,
+  libX11,
+  libXext,
+  libXpm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wmclock";
+  version = "1.0.16";
+
+  src = fetchurl {
+    url = "https://www.dockapps.net/download/wmclock-${finalAttrs.version}.tar.gz";
+    hash = "sha256-P4u13zFg1ZGdGc8m1FRJ5uEmDSovSF5h815kpJY5otM=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libX11
+    libXext
+    libXpm
+  ];
+
+  meta = {
+    description = "Clock dockapp for Window Maker";
+    homepage = "https://www.dockapps.net/wmclock";
+    license = lib.licenses.gpl2;
+    mainProgram = "wmclock";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.rem719 ];
+  };
+})
