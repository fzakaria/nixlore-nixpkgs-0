From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurite: fix build on exotic platforms
Date: Sun, 11 Oct 2026 21:25:39 +0000
Message-ID: <572972.patch.fe64f3c86519@nixpkgs.nixlore.dev>
In-Reply-To: <572972@nixpkgs.nixlore.dev>
References: <572972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572972/commits/fe64f3c8651944a192bef3d364c773f833926c2b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index 7bd89abea9c8..e3a09b343ba3 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -32,6 +32,10 @@ buildNpmPackage (finalAttrs: {
     libsecret
   ];
 
+  # @vscode/vsce-sign's postinstall script fails on exotic architectures.
+  # We ignore the scripts, and this does not change the output.
+  npmFlags = [ "--ignore-scripts" ];
+
   meta = {
     description = "Lightweight server clone of Azure Storage that simulates most of the commands supported by it with minimal dependencies";
     homepage = "https://github.com/Azure/Azurite";
