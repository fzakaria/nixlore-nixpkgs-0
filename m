From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqbit: 8.1.1 -> 9.0.0
Date: Sat, 31 Jan 2026 11:48:42 +0000
Message-ID: <485603.patch.c50397704ce5@nixpkgs.nixlore.dev>
In-Reply-To: <485603@nixpkgs.nixlore.dev>
References: <485603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485603/commits/c50397704ce5b2f6d83c5f3183c5c7ab4496e2b3
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index 12f3bd54af0c..255ce712ffe6 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -15,13 +15,13 @@
 let
   pname = "rqbit";
 
-  version = "8.1.1";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "ikatson";
     repo = "rqbit";
     rev = "v${version}";
-    hash = "sha256-5ErcI3hwC2EgxsjgEVlbHP1MzBf/LndpgTfynQGc29s=";
+    hash = "sha256-zcd3oVNntKxV25UWan//H523ph227Yhub/3N0wLfPiU=";
   };
 
   rqbit-webui = buildNpmPackage {
@@ -29,15 +29,15 @@ let
 
     inherit version src nodejs;
 
-    sourceRoot = "${src.name}/crates/librqbit/webui";
+    npmWorkspace = [ "crates/librqbit/webui" ];
 
-    npmDepsHash = "sha256-vib8jpf7Jn1qv0m/dWJ4TbisByczNbtEd8hIM5ll2Q8=";
+    npmDepsHash = "sha256-4q8u2B3HB19mBaEAVl9EDtt38e8aYHpUMADNaT98P7M=";
 
     installPhase = ''
       runHook preInstall
 
       mkdir -p $out/dist
-      cp -r dist/** $out/dist
+      cp -r ./crates/librqbit/webui/dist/** $out/dist
 
       runHook postInstall
     '';
@@ -46,7 +46,7 @@ in
 rustPlatform.buildRustPackage {
   inherit pname version src;
 
-  cargoHash = "sha256-gYasOjrG0oeT/6Ben57MKAvBtgpoSmZ93RZQqSXAxIc=";
+  cargoHash = "sha256-h0dPVqiQtkFo50CNHYn5Cqrm+l/j6RNJtFYUVyvioxI=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -77,6 +77,17 @@ rustPlatform.buildRustPackage {
   ];
   doInstallCheck = true;
 
+  checkFlags = [
+    # skip these tests since they require internet access
+    "--skip=tests::e2e::test_e2e_download_tcp"
+    "--skip=tests::e2e::test_e2e_download_utp"
+    "--skip=tests::e2e_stream::test_e2e_stream"
+    "--skip=upnp_server_adapter::tests::test_browse"
+  ];
+
+  # required by test `read_buf::tests::can_read_long_metainfo_correctlyv` in `aarch64-darwin`(sandbox=relaxed)
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     webui = rqbit-webui;
     updateScript = nix-update-script {
