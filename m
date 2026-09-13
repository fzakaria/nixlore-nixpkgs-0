From: "sharno" <sharnoby3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: allow local networking on Darwin
Date: Sun, 13 Sep 2026 02:13:08 +0000
Message-ID: <562744.patch.cae2a1dd466f@nixpkgs.nixlore.dev>
In-Reply-To: <562744@nixpkgs.nixlore.dev>
References: <562744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562744/commits/cae2a1dd466f0ba4f921b785bd20812017982a58
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite uses local HTTP servers, which require explicit loopback networking access in the Darwin sandbox.

Assisted-by: OpenCode (gpt-5.6-sol)
---
 pkgs/by-name/ha/handy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index fd3e12199868..64a06881d3dd 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -200,6 +200,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "$out/Applications/Handy.app/Contents/MacOS/handy"
   '';
 
+  # HTTP tests bind local TCP listeners, which the Darwin sandbox blocks by default.
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     cd ${finalAttrs.cargoRoot}
   ''
