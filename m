From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins: drop dead vendor postFetch
Date: Thu, 29 Oct 2026 00:56:53 +0000
Message-ID: <580324.patch.df04c9cfa083@nixpkgs.nixlore.dev>
In-Reply-To: <580324@nixpkgs.nixlore.dev>
References: <580324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580324/commits/df04c9cfa083aec94c70add44935152c4595dd08
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release tags no longer ship a vendor directory.

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/op/openbao/plugins/auth-aws/package.nix       | 3 ---
 pkgs/by-name/op/openbao/plugins/auth-azure/package.nix     | 3 ---
 pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix       | 3 ---
 pkgs/by-name/op/openbao/plugins/auth-github/package.nix    | 3 ---
 pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix  | 3 ---
 pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix | 3 ---
 6 files changed, 18 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix b/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
index 05f7fc4b62b2..673d75cfabc5 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
@@ -15,9 +15,6 @@ mkOpenbaoPlugin (finalAttrs: {
     repo = "openbao-plugins";
     tag = "auth-aws-v${finalAttrs.version}";
     hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
-    # The vendored tree has paths that only differ in case, which
-    # collide on case-insensitive filesystems.
-    postFetch = "rm -rf $out/vendor";
   };
 
   vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
diff --git a/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix b/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
index 759254e31696..04cf2885a1af 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
@@ -15,9 +15,6 @@ mkOpenbaoPlugin (finalAttrs: {
     repo = "openbao-plugins";
     tag = "auth-azure-v${finalAttrs.version}";
     hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
-    # The vendored tree has paths that only differ in case, which
-    # collide on case-insensitive filesystems.
-    postFetch = "rm -rf $out/vendor";
   };
 
   vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
diff --git a/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix b/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
index 6638ce9a2637..80099cddafe1 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
@@ -15,9 +15,6 @@ mkOpenbaoPlugin (finalAttrs: {
     repo = "openbao-plugins";
     tag = "auth-gcp-v${finalAttrs.version}";
     hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
-    # The vendored tree has paths that only differ in case, which
-    # collide on case-insensitive filesystems.
-    postFetch = "rm -rf $out/vendor";
   };
 
   vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
diff --git a/pkgs/by-name/op/openbao/plugins/auth-github/package.nix b/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
index 90925a1c5bb7..b4076531a62a 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
@@ -15,9 +15,6 @@ mkOpenbaoPlugin (finalAttrs: {
     repo = "openbao-plugins";
     tag = "auth-github-v${finalAttrs.version}";
     hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
-    # The vendored tree has paths that only differ in case, which
-    # collide on case-insensitive filesystems.
-    postFetch = "rm -rf $out/vendor";
   };
 
   vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
index 8cd1e2a55ad7..0518f257112d 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
@@ -15,9 +15,6 @@ mkOpenbaoPlugin (finalAttrs: {
     repo = "openbao-plugins";
     tag = "secrets-azure-v${finalAttrs.version}";
     hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
-    # The vendored tree has paths that only differ in case, which
-    # collide on case-insensitive filesystems.
-    postFetch = "rm -rf $out/vendor";
   };
 
   vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
index dfbe09bb0803..c150b2782129 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
@@ -15,9 +15,6 @@ mkOpenbaoPlugin (finalAttrs: {
     repo = "openbao-plugins";
     tag = "secrets-gcpkms-v${finalAttrs.version}";
     hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
-    # The vendored tree has paths that only differ in case, which
-    # collide on case-insensitive filesystems.
-    postFetch = "rm -rf $out/vendor";
   };
 
   vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
