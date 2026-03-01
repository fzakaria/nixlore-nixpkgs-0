From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ory: 0.3.4 -> 1.2.0
Date: Sun, 01 Mar 2026 01:15:02 +0000
Message-ID: <495376.patch.9a235e3792b8@nixpkgs.nixlore.dev>
In-Reply-To: <495376@nixpkgs.nixlore.dev>
References: <495376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495376/commits/9a235e3792b8c395494ce3c4442b8b19c9f3549e
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/ory/cli/compare/v0.3.4...v1.2.0
* changelog: https://github.com/ory/cli/releases/tag/v1.2.0
* newer version of ory cli reads `version` env var, and expects it in
  `vMAJOR.MINOR.PATCH` format. Rather than update `finalAttrs.version` I
  opted to temporarily export `version` to the expected format during
  postInstall phase. Appears to be a known bug in upstream (see:
  ory/cli#404)
---
 pkgs/by-name/or/ory/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
index 4028fe1b2f04..5ba8a09a9d9f 100644
--- a/pkgs/by-name/or/ory/package.nix
+++ b/pkgs/by-name/or/ory/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ory";
-  version = "0.3.4";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "ory";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q7+Fpttgx62GbKxCCiEDlX//e/pNO24e7KhhBeGRDH0=";
+    hash = "sha256-WqVcVqdgzlI6OvgLA4OViBsU0DGaTnv5F+Ew58UzQlM=";
   };
 
   nativeBuildInputs = [
@@ -29,12 +29,12 @@ buildGoModule (finalAttrs: {
     "sqlite"
   ];
 
-  vendorHash = "sha256-B0y1JVjJmC5eitn7yIcDpl+9+xaBDJBMdvm+7N/ZxTk=";
-
+  vendorHash = "sha256-W7yi6CSioLnLmOsK7hdB3C96fV7METOe+wzKKMWpphw=";
   postInstall = ''
     mv $out/bin/cli $out/bin/ory
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export version=v${finalAttrs.version}
     installShellCompletion --cmd ory \
       --bash <($out/bin/ory completion bash) \
       --fish <($out/bin/ory completion fish) \
