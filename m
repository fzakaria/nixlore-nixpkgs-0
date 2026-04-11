From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] netlify-cli: Use mkPackage
Date: Sat, 11 Apr 2026 15:41:59 +0000
Message-ID: <509008.patch.c3ce888c226b@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/c3ce888c226bf0cd4459f13135fe00a7fb74c7af
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the all-packages.nix entry to be removed
thanks to pkgs/by-name 🎉
---
 pkgs/by-name/ne/netlify-cli/package.nix | 110 +++++++++++++-----------
 1 file changed, 60 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index 4765aeb9b804..81e61d1189bd 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -1,50 +1,60 @@
-{
-  buildNpmPackage,
-  callPackage,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  nodejs,
-  pkg-config,
-  vips,
-}:
-
-buildNpmPackage rec {
-  pname = "netlify-cli";
-  version = "23.15.0";
-
-  src = fetchFromGitHub {
-    owner = "netlify";
-    repo = "cli";
-    tag = "v${version}";
-    hash = "sha256-y81VmYt5NDXNcipPY4DIWDICF3a0eETJVQRFRATi1Dk=";
-  };
-
-  # Prevent postinstall script from running before package is built
-  # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
-  # This currently breaks completions: https://github.com/NixOS/nixpkgs/issues/455005
-  postPatch = ''
-    touch .git
-  '';
-
-  npmDepsHash = "sha256-yKDLaNIofYLsoWvxaZUfY+LyVd/s4NGD+LEmd9Y7CAA=";
-
-  inherit nodejs;
-
-  buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
-
-  passthru = {
-    tests.test = callPackage ./test.nix { };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Netlify command line tool";
-    homepage = "https://github.com/netlify/cli";
-    changelog = "https://github.com/netlify/cli/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ roberth ];
-    mainProgram = "netlify";
-  };
-}
+{ mkPackage }:
+mkPackage (
+  {
+    lib,
+    layers,
+    stdenv,
+    fetchFromGitHub,
+    nix-update-script,
+    pkg-config,
+    vips,
+    callPackage,
+    testers,
+    ...
+  }:
+  [
+    (layers.derivation { inherit stdenv; })
+    (this: old: {
+      name = "netlify-cli";
+      version = "23.15.0";
+
+      npmFetch.hash = "sha256-yKDLaNIofYLsoWvxaZUfY+LyVd/s4NGD+LEmd9Y7CAA=";
+
+      setup = {
+        buildInputs = [ vips ];
+        nativeBuildInputs = [ pkg-config ];
+        src = fetchFromGitHub {
+          owner = "netlify";
+          repo = "cli";
+          tag = "v${this.version}";
+          hash = "sha256-y81VmYt5NDXNcipPY4DIWDICF3a0eETJVQRFRATi1Dk=";
+        };
+
+        # Prevent postinstall script from running before package is built
+        # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
+        # This currently breaks completions: https://github.com/NixOS/nixpkgs/issues/455005
+        postPatch = ''
+          touch .git
+        '';
+      };
+
+      public = old.public // {
+        tests = {
+          version = testers.testVersion { package = this.public; };
+          run = callPackage ./test.nix { netlify-cli = this.public; };
+        };
+        updateScript = nix-update-script { };
+      };
+
+      meta = {
+        description = "Netlify command line tool";
+        homepage = "https://github.com/netlify/cli";
+        changelog = "https://github.com/netlify/cli/blob/v${this.version}/CHANGELOG.md";
+        license = lib.licenses.mit;
+        maintainers = with lib.maintainers; [ roberth ];
+        mainProgram = "netlify";
+      };
+    })
+    layers.buildNpmPackage
+  ]
+)
