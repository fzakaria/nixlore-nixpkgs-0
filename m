From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lasuite-meet-addon-outlook: init at 1.15.0
Date: Wed, 06 May 2026 17:30:45 +0000
Message-ID: <517379.patch.1a075af92cc7@nixpkgs.nixlore.dev>
In-Reply-To: <517379@nixpkgs.nixlore.dev>
References: <517379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517379/commits/1a075af92cc75783194ea1b522f5c11b0494f4db
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/lasuite-meet-addon-outlook/package.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-meet-addon-outlook/package.nix

diff --git a/pkgs/by-name/la/lasuite-meet-addon-outlook/package.nix b/pkgs/by-name/la/lasuite-meet-addon-outlook/package.nix
new file mode 100644
index 000000000000..7a36a2f36d71
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-meet-addon-outlook/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  buildNpmPackage,
+  pkg-config,
+  libsecret,
+}:
+
+buildNpmPackage rec {
+  pname = "lasuite-meet-frontend";
+  version = "1.15.0";
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "meet";
+    tag = "v${version}";
+    hash = "sha256-18DcrrEvqWR6caEVZYxQlSnKcxItEpNE+bMhtS4Aa0M=";
+  };
+
+  sourceRoot = "source/src/addons/outlook";
+
+  npmDeps = fetchNpmDeps {
+    inherit version src;
+    sourceRoot = "source/src/addons/outlook";
+    hash = "sha256-ReYXXYFzqZl0HWAgLdlw25ZamZJ06Aez8g1Tv/Nt3cE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libsecret
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Microsoft Outlook add-in support for LaSuite Meet";
+    homepage = "https://github.com/suitenumerique/meet";
+    changelog = "https://github.com/suitenumerique/meet/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.all;
+  };
+}
