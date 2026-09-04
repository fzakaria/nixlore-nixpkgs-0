From: "sarin" <me@s4r.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_12: init at 12.3.4
Date: Fri, 04 Sep 2026 16:42:52 +0000
Message-ID: <559955.patch.a0eddffcf726@nixpkgs.nixlore.dev>
In-Reply-To: <559955@nixpkgs.nixlore.dev>
References: <559955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559955/commits/a0eddffcf726ae56da9d5119617b839821e87eb2
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 11 +++-
 pkgs/development/tools/pnpm/next.nix    | 77 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 3 files changed, 88 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/pnpm/next.nix

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 973a1b0016bf..7f59433a99f7 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -65,5 +65,14 @@ let
     );
 
   mkPnpm = versionSuffix: variant: nameValuePair "pnpm_${versionSuffix}" (callPnpm variant);
+
+  pnpm_12 = callPackage ./next.nix {
+    version = "12.3.4";
+    hash = "sha256-EAF5ZeABBX4Wdn08OVria9zKcTIJ8i9EIjb9gsaCAo4=";
+    cargoHash = "sha256-I54W1Ig6mn3/BsBiL5qc8aUZmSY2IGEY2QSXG0V1W1w=";
+  };
 in
-mapAttrs' mkPnpm variants
+(mapAttrs' mkPnpm variants)
+// {
+  inherit pnpm_12;
+}
diff --git a/pkgs/development/tools/pnpm/next.nix b/pkgs/development/tools/pnpm/next.nix
new file mode 100644
index 000000000000..77f2c39531db
--- /dev/null
+++ b/pkgs/development/tools/pnpm/next.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  testers,
+
+  version,
+  hash,
+  cargoHash,
+  knownVulnerabilities ? [ ],
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pnpm";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "pnpm";
+    repo = "pnpm";
+    tag = "v${finalAttrs.version}";
+    inherit hash;
+  };
+
+  inherit cargoHash;
+
+  cargoBuildFlags = [
+    "--bin"
+    "pnpm"
+  ];
+
+  # Integration tests require running network and external fixtures
+  doCheck = false;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  # TODO: find a proper way to provide pnpx/pnx (which run `pnpm dlx "$@"`).
+  postInstall = ''
+    install -d $out/bin
+    ln -s pnpm $out/bin/pn
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/pnpm completion bash > pnpm.bash
+    $out/bin/pnpm completion fish > pnpm.fish
+    $out/bin/pnpm completion zsh > pnpm.zsh
+    installShellCompletion pnpm.{bash,fish,zsh}
+  '';
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    description = "Fast, disk space efficient package manager for JavaScript";
+    homepage = "https://pnpm.io/";
+    changelog = "https://github.com/pnpm/pnpm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      gepbird
+    ];
+    platforms = lib.platforms.all;
+    mainProgram = "pnpm";
+    inherit knownVulnerabilities;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dce21e804cb1..51c39a95c19e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2733,6 +2733,7 @@ with pkgs;
     pnpm_10_34_0
     pnpm_10
     pnpm_11
+    pnpm_12
     ;
   pnpm = pnpm_11;
 
