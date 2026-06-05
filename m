From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snouty: enable networking on darwin
Date: Fri, 05 Jun 2026 22:20:15 +0000
Message-ID: <528610.patch.b9fb78fae740@nixpkgs.nixlore.dev>
In-Reply-To: <528610@nixpkgs.nixlore.dev>
References: <528610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528610/commits/b9fb78fae740e61df5a50ccf8783e67eb4a407c3
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
