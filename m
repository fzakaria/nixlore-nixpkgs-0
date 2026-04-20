From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niimblue: init at 0-unstable-2026-05-04
Date: Mon, 20 Apr 2026 21:29:43 +0000
Message-ID: <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
In-Reply-To: <511882@nixpkgs.nixlore.dev>
References: <511882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882/commits/ecf4b2b14b0d83b28e330a6721c1b2e6464cf0dd
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimblue/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ni/niimblue/package.nix

diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
new file mode 100644
index 000000000000..1f23d220868e
--- /dev/null
+++ b/pkgs/by-name/ni/niimblue/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  npm-lockfile-fix,
+}:
+
+buildNpmPackage {
+  pname = "niimblue";
+  version = "0-unstable-2026-05-04";
+
+  src = fetchFromGitHub {
+    owner = "MultiMote";
+    repo = "niimblue";
+    rev = "89aed31a5162b282d2100dd2c2e3d90584153e41";
+    hash = "sha256-3Vrph+AVBLDSlP29JfYrPBjmpBCiM+EtApthelEBggc=";
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+    '';
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r dist/* $out
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-+jVD0lfOrQ3hQE15yfcB0dVnPZBFo/naLXhFRiPFUGs=`";
+
+  meta = {
+    description = "Design and print labels with NIIMBOT printers directly from your PC or mobile web browser";
+    homepage = "https://github.com/MultiMote/niimblue";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "niimblue";
+    platforms = lib.platforms.all;
+  };
+}
