From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gagit: init at 4
Date: Tue, 22 Sep 2026 10:42:19 +0000
Message-ID: <565810.patch.523316830142@nixpkgs.nixlore.dev>
In-Reply-To: <565810@nixpkgs.nixlore.dev>
References: <565810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565810/commits/5233168301422e64777638ad790bcc2483e0ae90
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gagit/package.nix | 73 +++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ga/gagit/package.nix

diff --git a/pkgs/by-name/ga/gagit/package.nix b/pkgs/by-name/ga/gagit/package.nix
new file mode 100644
index 000000000000..9208b988fc4c
--- /dev/null
+++ b/pkgs/by-name/ga/gagit/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  resholve,
+  fetchzip,
+  bash,
+  coreutils,
+  git,
+  meson,
+  ninja,
+}:
+
+resholve.mkDerivation (finalAttrs: {
+  pname = "gagit";
+  version = "4";
+
+  src = fetchzip {
+    url = "https://gitweb.gentoo.org/proj/gagit.git/snapshot/gagit-${finalAttrs.version}.tar.gz";
+    hash = "sha256-V8qLZu2dpbUbpHZ5AH7Zr6HcgujjnWw9DFLF4K57RCc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  solutions = {
+    default = {
+      scripts = [ "bin/gagit" ];
+      interpreter = lib.getExe bash;
+      inputs = [
+        coreutils
+        git
+      ];
+      keep = {
+        # Based on $EDITOR and --editor, defaulting to vim.
+        # Providing it is up to the user.
+        "$editor" = true;
+      };
+      execer = [
+        # Resholve can't handle git yet. I don't see any subexec in the script.
+        "cannot:${lib.getExe git}"
+      ];
+    };
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Gentoo AGit workflow tool";
+    homepage = "https://gitweb.gentoo.org/proj/gagit.git/";
+    license = lib.licenses.gpl2Plus;
+    longDescription = ''
+      GAGit is yet another AGit workflow tool, dedicated to pushing to the
+      Gentoo Codeberg mirrors. The goal is to:
+
+        1. Automatically figure out the correct remote and target branch,
+           accounting for different setups (such as GURU using dev).
+        2. Use the editor to provide the initial pull request description,
+        respecting the pull request template.
+        3. Set upstream for the branch to make PR updates easy.
+    '';
+    maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "gagit";
+    platforms = lib.platforms.all;
+  };
+})
