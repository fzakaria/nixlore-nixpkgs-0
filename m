From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbom-tool: fix build on x86_64-darwin
Date: Wed, 18 Feb 2026 12:36:26 +0000
Message-ID: <491753.patch.f199de99bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <491753@nixpkgs.nixlore.dev>
References: <491753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491753/commits/f199de99bd8db8c85eef699a0f98c661806a1fba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a420d399e5d0839eba1f54b83959b4ca52fc004c)
---
 pkgs/by-name/sb/sbom-tool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sb/sbom-tool/package.nix b/pkgs/by-name/sb/sbom-tool/package.nix
index 5c38f4a70967..74d43aa9cc01 100644
--- a/pkgs/by-name/sb/sbom-tool/package.nix
+++ b/pkgs/by-name/sb/sbom-tool/package.nix
@@ -26,6 +26,8 @@ buildDotnetModule rec {
 
   dotnetBuildFlags = [
     "-p:MinVerVersionOverride=${version}"
+    # this is fragile with sdk updates
+    "-p:EnforceCodeStyleInBuild=false"
   ];
 
   dotnetInstallFlags = [
