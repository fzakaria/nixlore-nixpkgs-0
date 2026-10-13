From: "Spenser Truex" <truex@equwal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sad-2f30: init at 0-unstable-2021-01-21
Date: Tue, 13 Oct 2026 13:36:20 +0000
Message-ID: <573601.patch.fd16d2d343fe@nixpkgs.nixlore.dev>
In-Reply-To: <573601@nixpkgs.nixlore.dev>
References: <573601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573601/commits/fd16d2d343fe37fe194dadb28684aa9deb5494ab
X-GitHub-Login: equwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sa/sad-2f30/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sa/sad-2f30/package.nix

diff --git a/pkgs/by-name/sa/sad-2f30/package.nix b/pkgs/by-name/sa/sad-2f30/package.nix
new file mode 100644
index 000000000000..92989563c71e
--- /dev/null
+++ b/pkgs/by-name/sa/sad-2f30/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  alsa-lib,
+  libsndfile,
+  libvorbis,
+  mpg123,
+  sndio,
+  soxr,
+}:
+
+stdenv.mkDerivation {
+  pname = "sad-2f30";
+  version = "0-unstable-2021-01-21";
+
+  src = fetchgit {
+    url = "https://git.2f30.org/sad";
+    rev = "103dca11868636dba3b8ae04ab4dbbc7bd5b8b9f";
+    hash = "sha256-P4Ok9ufhB5/O9j4yV+9LM35zOlFxKpHkpIjSTic4a/E=";
+  };
+
+  buildInputs = [
+    alsa-lib
+    libsndfile
+    libvorbis
+    mpg123
+    sndio
+    soxr
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Simple audio daemon controlled over a UNIX socket";
+    homepage = "https://git.2f30.org/sad/";
+    license = lib.licenses.isc;
+    mainProgram = "sad";
+    maintainers = with lib.maintainers; [ equwal ];
+    platforms = lib.platforms.linux;
+  };
+}
