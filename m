From: "Alexander Nabokikh" <alexander.nabokikh@olx.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: fixed darwin build failure
Date: Thu, 15 Oct 2026 07:49:06 +0000
Message-ID: <574333.patch.d6204e5957db@nixpkgs.nixlore.dev>
In-Reply-To: <574333@nixpkgs.nixlore.dev>
References: <574333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574333/commits/d6204e5957db4027e795acedff52270e5245717d
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index cbd861321beb..193d32f9fdd1 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -72,6 +72,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # PermissionDenied (Operation not permitted)
     "--skip=change_password"
     "--skip=multi_user_test"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Times out waiting for captured output on Darwin.
+    # https://github.com/NixOS/nixpkgs/issues/573527
+    "--skip=filtered_commands_leave_no_captured_output"
   ];
 
   preCheck = ''
