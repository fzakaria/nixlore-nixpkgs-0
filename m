From: "Th1nkK1D" <witheep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ark: init wrapper
Date: Mon, 15 Dec 2025 17:39:43 +0000
Message-ID: <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079/commits/9ce48289ad167672c84152ffd236abe804a00220
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ark/package.nix |  6 +++
 pkgs/by-name/ar/ark/wrapper.nix | 71 +++++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ar/ark/wrapper.nix

diff --git a/pkgs/by-name/ar/ark/package.nix b/pkgs/by-name/ar/ark/package.nix
index fbdbed890c23..148fda02a423 100644
--- a/pkgs/by-name/ar/ark/package.nix
+++ b/pkgs/by-name/ar/ark/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   rustPlatform,
   fetchFromGitHub,
   cmake,
@@ -44,6 +45,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --suffix PATH : ${lib.makeBinPath [ R ]}
   '';
 
+  passthru.wrapper = callPackage ./wrapper.nix {
+    ark = finalAttrs.finalPackage;
+    inherit R;
+  };
+
   meta = {
     description = "R kernel for Jupyter applications, powering Positron's R support";
     homepage = "https://github.com/posit-dev/ark";
diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
new file mode 100644
index 000000000000..e86c01d1c7ba
--- /dev/null
+++ b/pkgs/by-name/ar/ark/wrapper.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  runCommand,
+  R,
+  ark,
+  jq,
+  makeWrapper,
+  rPackages,
+  recommendedPackages ? with rPackages; [
+    boot
+    class
+    cluster
+    codetools
+    foreign
+    KernSmooth
+    lattice
+    MASS
+    Matrix
+    mgcv
+    nlme
+    nnet
+    rpart
+    spatial
+    survival
+  ],
+  # Override this attribute to register additional libraries.
+  packages ? [ ],
+}:
+
+runCommand (ark.name + "-wrapper")
+  {
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    buildInputs = [
+      R
+      ark
+      jq
+    ]
+    ++ recommendedPackages
+    ++ packages;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    passthru = { inherit recommendedPackages; };
+
+    meta = ark.meta // {
+      maintainers = with lib.maintainers; [ Th1nkK1D ];
+      # To prevent builds on hydra
+      hydraPlatforms = [ ];
+      # prefer wrapper over the package
+      priority = (ark.meta.priority or lib.meta.defaultPriority) - 1;
+    };
+  }
+  ''
+    mkdir -p $out/share $out/nix-support
+
+    makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
+      --prefix "R_HOME" ":" "${R}/lib/R" \
+      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"
+
+    JUPYTER_PATH=$out/share $out/bin/ark --install > /dev/null
+
+    cat $out/share/kernels/ark/kernel.json \
+      | jq --arg R_HOME "${R}/lib/R" '.env["R_HOME"] = $R_HOME' \
+      | jq --arg R_LIBS_SITE "$R_LIBS_SITE" '.env["R_LIBS_SITE"] = $R_LIBS_SITE' > kernel.tmp
+
+    mv kernel.tmp $out/share/kernels/ark/kernel.json
+
+    echo "export JUPYTER_PATH=$out/share" > $out/nix-support/setup-hook
+  ''
