From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetring: init at 0.32
Date: Thu, 13 Aug 2026 19:45:06 +0000
Message-ID: <552392.patch.e397fa8256fe@nixpkgs.nixlore.dev>
In-Reply-To: <552392@nixpkgs.nixlore.dev>
References: <552392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552392/commits/e397fa8256fe23e2423de151613c40f24e8b1c07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 40a1358515eedb03e7e02203706408c9cd3f1272)
---
 pkgs/by-name/je/jetring/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/je/jetring/package.nix

diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
new file mode 100644
index 000000000000..ebc77c893c40
--- /dev/null
+++ b/pkgs/by-name/je/jetring/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenvNoCC,
+  nix-update-script,
+  installShellFiles,
+  makeWrapper,
+  perl,
+  gnupg,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jetring";
+  version = "0.32";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "jetring";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-oaZXy/BO0mDYvDPW0OP38fXZTZSrcUCW7uYuwCMBPDc=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = [
+    perl
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin jetring-{accept,apply,build,diff,explode,gen,review,signindex,checksum}
+
+    for f in $out/bin/*; do
+      wrapProgram "$f" --prefix PATH : ${lib.makeBinPath [ gnupg ]}
+    done
+
+    installManPage *.{1,7}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Maintenance of gpg keyrings using changesets";
+    homepage = "https://salsa.debian.org/debian/jetring";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
