From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hcom: fix checkPhase
Date: Wed, 01 Jul 2026 14:55:24 +0000
Message-ID: <537455.patch.49d03e2409fc@nixpkgs.nixlore.dev>
In-Reply-To: <537455@nixpkgs.nixlore.dev>
References: <537455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537455/commits/49d03e2409fc033613927310ff759bd1dfb93dce
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcom/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/hc/hcom/package.nix b/pkgs/by-name/hc/hcom/package.nix
index b2f224401eec..23a04fb00be0 100644
--- a/pkgs/by-name/hc/hcom/package.nix
+++ b/pkgs/by-name/hc/hcom/package.nix
@@ -24,6 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = true;
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  checkFlags = [
+    # tries to read $PATH
+    "--skip=shell_env::tests::resolver_discards_stderr_without_breaking_env_resolution"
+    # tries to read shell pid
+    "--skip=shell_env::tests::timeout_kills_shell_process_group"
+  ];
+
+  # tons of unit tests use local ports
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
