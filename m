From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photocraft: fix build on darwin
Date: Tue, 27 Oct 2026 10:36:02 +0000
Message-ID: <579618.patch.2076bf3f2781@nixpkgs.nixlore.dev>
In-Reply-To: <579618@nixpkgs.nixlore.dev>
References: <579618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579618/commits/2076bf3f2781f25b0407806012ef1c5aed5cee1e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index fab51a17e180..1de6b7e302b3 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -142,6 +142,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
