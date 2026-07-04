From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snouty: enable networking on darwin
Date: Sat, 04 Jul 2026 05:25:22 +0000
Message-ID: <538308.patch.25dd1cab8810@nixpkgs.nixlore.dev>
In-Reply-To: <538308@nixpkgs.nixlore.dev>
References: <538308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538308/commits/25dd1cab88105acba1f9923cdbd74c1ec2f5f341
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9fb78fae740e61df5a50ccf8783e67eb4a407c3)
---
 pkgs/by-name/sn/snouty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 0fa03747f8d9..2f9609b9b534 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -52,6 +52,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "version";
   doInstallCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
