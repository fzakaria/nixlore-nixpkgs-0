From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiwatch: init at 1.0.1
Date: Fri, 31 Jul 2026 15:37:56 +0000
Message-ID: <547806.patch.df899d447054@nixpkgs.nixlore.dev>
In-Reply-To: <547806@nixpkgs.nixlore.dev>
References: <547806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547806/commits/df899d447054e178261e8bb8024f4fdb0b92239a
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiwatch/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/mu/multiwatch/package.nix

diff --git a/pkgs/by-name/mu/multiwatch/package.nix b/pkgs/by-name/mu/multiwatch/package.nix
new file mode 100644
index 000000000000..603a9035ba0f
--- /dev/null
+++ b/pkgs/by-name/mu/multiwatch/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  libev,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "multiwatch";
+  version = "1.0.1";
+
+  src = fetchgit {
+    url = "https://git.lighttpd.net/lighttpd/multiwatch.git";
+    tag = "multiwatch-${finalAttrs.version}";
+    hash = "sha256-v5M/qjvmFzLvOn5hntTBRV/16W8CCFHnZ/Q401Xb83g=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libev
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Forks and watches multiple instances of a program in the same context";
+    longDescription = ''
+      Multiwatch forks multiple instance of one application and keeps them running.
+      It is made to be used with spawn-fcgi, so all forks share the same fastcgi
+      socket (no web server restart needed if you increase/decrease the number of
+      forks), and it is easier than setting up multiple daemontool supervised
+      instances.
+    '';
+    homepage = "https://redmine.lighttpd.net/projects/multiwatch";
+    license = lib.licenses.mit;
+    mainProgram = "multiwatch";
+    maintainers = with lib.maintainers; [ definfo ];
+    platforms = lib.platforms.unix;
+  };
+})
