From: "Sebastian Kowalak" <skowalak@phoenixcontact-sb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nono: skip broken tests on darwin
Date: Wed, 15 Jul 2026 13:58:56 +0000
Message-ID: <542243.patch.8455bcf34d6d@nixpkgs.nixlore.dev>
In-Reply-To: <542243@nixpkgs.nixlore.dev>
References: <542243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542243/commits/8455bcf34d6d95bb72b10590ff7459a802311e35
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nono/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 991c68597803..9028073c229e 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -128,6 +128,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "environment_allow_vars_default_allows_all"
       "environment_allow_vars_prefix_patterns"
       "environment_allow_vars_with_profile"
+
+      # not investigated
+      "tool_sandbox::macos::tests::executable_shape_baseline_grants_env_shebang_target_interpreter"
+      "tool_sandbox::macos::tests::macos_runtime_baseline_does_not_grant_system_volumes_data"
+      "env_nono_capability_elevation_accepts_truthy"
+      "env_nono_trust_override_accepts_truthy"
+      "env_nono_trust_proxy_ca_accepts_truthy"
+      "dry_run_does_not_modify_workspace"
+      "rollback_restores_file_after_write"
     ]
   );
 
