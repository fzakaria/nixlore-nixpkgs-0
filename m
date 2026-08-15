From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpauth: fix build in darwin sandbox
Date: Sat, 15 Aug 2026 03:09:44 +0000
Message-ID: <552862.patch.35947752090f@nixpkgs.nixlore.dev>
In-Reply-To: <552862@nixpkgs.nixlore.dev>
References: <552862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552862/commits/35947752090f16caf4099e39a21e5aa347e7e96b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9531495b0640282ee00d52c7f375ed1b70a87332)
---
 pkgs/by-name/gp/gpauth/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index c7759ccae790..3c2dec71168c 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -37,6 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fail in sandbox because netdev tries to read SystemConfiguration
+    "--skip=cli::tests::host_id_arg_sets_profile_host_id_seed"
+    "--skip=cli::tests::client_version_arg_sets_profile_client_version"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
