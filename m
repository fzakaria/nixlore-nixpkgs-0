From: "V. Luna" <git@luna.ht>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uxncli: init at 1.0-unstable-2026-09-11
Date: Sat, 19 Sep 2026 04:00:10 +0000
Message-ID: <564777.patch.e9876a843fa5@nixpkgs.nixlore.dev>
In-Reply-To: <564777@nixpkgs.nixlore.dev>
References: <564777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564777/commits/e9876a843fa5074fc56320fa8817c9237d3ae89d
X-GitHub-Login: vkluna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 12 ++++----
 pkgs/by-name/ux/uxncli/package.nix | 46 ++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ux/uxncli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c67250240d0c..ddeb05011c77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30679,18 +30679,18 @@
     githubId = 1476338;
     name = "Viktor Illmer";
   };
-  vlaci = {
-    email = "laszlo.vasko@outlook.com";
-    github = "vlaci";
-    githubId = 1771332;
-    name = "László Vaskó";
-  };
   vkluna = {
     email = "git@luna.ht";
     github = "vkluna";
     githubId = 76712878;
     name = "V. Luna";
   };
+  vlaci = {
+    email = "laszlo.vasko@outlook.com";
+    github = "vlaci";
+    githubId = 1771332;
+    name = "László Vaskó";
+  };
   vlinkz = {
     email = "vmfuentes64@gmail.com";
     github = "vlinkz";
diff --git a/pkgs/by-name/ux/uxncli/package.nix b/pkgs/by-name/ux/uxncli/package.nix
new file mode 100644
index 000000000000..ab5e72ff59d1
--- /dev/null
+++ b/pkgs/by-name/ux/uxncli/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "uxncli";
+  version = "1.0-unstable-2026-09-11";
+
+  src = fetchFromSourcehut {
+    owner = "~rabbits";
+    repo = "uxncli";
+    rev = "e3e49f62806d91cf8647efcd5dbcc4a0c861ab50";
+    hash = "sha256-xpB6GRJck8krB3iUy9x3aO68t65Lnpym7hfEN6lBiBY=";
+  };
+
+  strictDeps = true;
+
+  buildFlags = [ "bin/uxncli" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/uxncli $out/bin/uxncli
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://git.sr.ht/~rabbits/uxncli";
+    description = "Partial Varvara Ordinator, written in C89";
+    longDescription = ''
+      A partial emulator for the Varvara Ordinator, written in ANSI C.
+
+      This emulator has a limited features, it has just enough device support as to be capable of assembling roms with Drifblim.
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vkluna ];
+    mainProgram = "uxncli";
+    platforms = lib.platforms.unix;
+  };
+})
