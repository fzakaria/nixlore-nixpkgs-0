From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-auth: add __darwinAllowLocalNetworking
Date: Tue, 07 Jul 2026 14:54:52 +0000
Message-ID: <539296.patch.672006cc7575@nixpkgs.nixlore.dev>
In-Reply-To: <539296@nixpkgs.nixlore.dev>
References: <539296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539296/commits/672006cc75754bafdcd18520b3f1ec4d77af0614
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-auth/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nix-auth/package.nix b/pkgs/by-name/ni/nix-auth/package.nix
index 74e0b398a057..2b75b21afbf5 100644
--- a/pkgs/by-name/ni/nix-auth/package.nix
+++ b/pkgs/by-name/ni/nix-auth/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
     "-X=github.com/numtide/nix-auth/internal/version.Version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
