From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui: init at 0-unstable-2026-11-05
Date: Thu, 12 Nov 2026 18:00:59 +0000
Message-ID: <587288.patch.edad99c5d1d9@nixpkgs.nixlore.dev>
In-Reply-To: <587288@nixpkgs.nixlore.dev>
References: <587288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587288/commits/edad99c5d1d903e48f95f96af9fc3c13413e24e1
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-ui/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/in/incus-ui/package.nix

diff --git a/pkgs/by-name/in/incus-ui/package.nix b/pkgs/by-name/in/incus-ui/package.nix
new file mode 100644
index 000000000000..a55f2331c60e
--- /dev/null
+++ b/pkgs/by-name/in/incus-ui/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nix-update-script,
+}:
+
+buildNpmPackage {
+  pname = "incus-ui";
+  #version = "0.1";
+  version = "0-unstable-2026-11-05";
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "lxc";
+    repo = "incus-ui";
+    #tag = "v-${finalAttrs.version}";
+    rev = "90c8a42abba08e7eb646dbbfc195080cefd789b8";
+    hash = "sha256-s1XPV/lzVnzY2VDjfUE90/PU/X+YAxWsi+opyI/Gq6k=";
+  };
+
+  npmDepsHash = "sha256-52orxwT4s54TzyQCPhK5GxwCn4+e0FPCORDfcXL0ibk=";
+
+  dontNpmInstall = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist/. $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Incus web UI";
+    homepage = "https://github.com/zabbly/incus-ui-canonical";
+    #changelog = "https://github.com/zabbly/incus-ui-canonical/-/releases/${finalAttrs.src.tag}"
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.lxc ];
+    platforms = lib.platforms.linux;
+  };
+}
