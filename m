From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bricolage-grotesque: init at 0-unstable-2023-07-19
Date: Wed, 09 Dec 2026 16:45:31 +0000
Message-ID: <599918.patch.441d3c46f6f6@nixpkgs.nixlore.dev>
In-Reply-To: <599918@nixpkgs.nixlore.dev>
References: <599918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599918/commits/441d3c46f6f6a94944d7b0ffdda6edbd534e341d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b27268cdc14933fbc4ec7196165cdc88bef6b1ce)
---
 .../br/bricolage-grotesque/package.nix        | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/br/bricolage-grotesque/package.nix

diff --git a/pkgs/by-name/br/bricolage-grotesque/package.nix b/pkgs/by-name/br/bricolage-grotesque/package.nix
new file mode 100644
index 000000000000..93df99517e09
--- /dev/null
+++ b/pkgs/by-name/br/bricolage-grotesque/package.nix
@@ -0,0 +1,64 @@
+{
+  fetchFromGitHub,
+  gftools,
+  installFonts,
+  lib,
+  ninja,
+  nix-update-script,
+  python3,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bricolage-grotesque";
+  version = "0-unstable-2023-07-19";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "ateliertriay";
+    repo = "bricolage";
+    rev = "84745e5b96261ae5f8c6c856e262fe78d1d6efdd";
+    hash = "sha256-K79ojosZqVg3S9cfBzI3d7ny+90cLCJq7W4XNotsP14=";
+  };
+
+  postPatch = ''
+    # remove prebuilt fonts
+    rm -r fonts
+
+    # we use a custom buildPhase and let installFonts handle the installPhase
+    rm Makefile
+  '';
+
+  nativeBuildInputs = [
+    gftools
+    installFonts
+    ninja
+  ];
+
+  dontUseNinjaBuild = true;
+  dontUseNinjaInstall = true;
+
+  buildPhase = ''
+    runHook preBuild
+    gftools builder sources/config.yaml
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Expressive variable font with weight, width and optical size axis";
+    homepage = "https://github.com/ateliertriay/bricolage";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.all;
+  };
+})
