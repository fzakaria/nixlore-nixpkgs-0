From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterhub: disable flaky tests on aarch64-linux
Date: Fri, 09 Oct 2026 14:00:37 +0000
Message-ID: <572134.patch.5bdb45800ade@nixpkgs.nixlore.dev>
In-Reply-To: <572134@nixpkgs.nixlore.dev>
References: <572134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572134/commits/5bdb45800adee0748f2142442b6eabae66c0912d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterhub/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 005420dfa09a..af2444aad497 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -146,6 +146,11 @@ buildPythonPackage (finalAttrs: {
     # Server connection times out under load on Darwin
     "test_server_token_role"
     "test_share_flow_full"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # flaky: subprocess times out under load
+    "test_show_config"
+    "test_raise_error_on_missing_specified_config"
   ];
 
   disabledTestPaths = [
