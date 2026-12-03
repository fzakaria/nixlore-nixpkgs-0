From: "joshuata" <3958801+joshuata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixpkgs: mise: address sandbox test failures
Date: Thu, 03 Dec 2026 16:25:52 +0000
Message-ID: <597104.patch.cec174c50c18@nixpkgs.nixlore.dev>
In-Reply-To: <597104@nixpkgs.nixlore.dev>
References: <597104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597104/commits/cec174c50c187986d64d66d2196c57134f03ee1c
X-GitHub-Login: joshuata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: copilot-swe-agent[bot] <198982749+Copilot@users.noreply.github.com>
---
 pkgs/by-name/mi/mise/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 93d6e7b0dc41..286e29106639 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -207,6 +207,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # chmods setuid, which the sandbox refuses
     "--skip"
     "system_install::tests::archive_boundary"
+    # ownership checks want every path component up to / owned by root or the
+    # build user, which the sandbox's user namespace does not show
+    "--skip"
+    "plugins::system_plugins::tests::"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_each_link_on_the_way"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_the_directories_a_link_leads_through"
+    "--skip"
+    "sandbox::landlock::tests::test_network_only_sandbox_keeps_reparenting_an_outer_sandbox_allows"
   ];
 
   # every test process resets the same fixed $HOME/cwd
@@ -261,7 +271,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
             for shl in bash fish zsh; do
               echo "testing $shl"
-              usage complete-word --shell $shl --file <(mise usage)
+              usage complete-word --shell $shl --file <(mise usage) -- mise ""
             done
 
             touch $out
