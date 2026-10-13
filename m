From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-c: enable structuredAttrs
Date: Tue, 13 Oct 2026 22:25:31 +0000
Message-ID: <573802.patch.d3348d861c77@nixpkgs.nixlore.dev>
In-Reply-To: <573802@nixpkgs.nixlore.dev>
References: <573802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573802/commits/d3348d861c777e93fa8ce36815e33ae9a2a70b81
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-c/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-c/package.nix b/pkgs/by-name/ca/cargo-c/package.nix
index 159334080752..4c09d6238bd4 100644
--- a/pkgs/by-name/ca/cargo-c/package.nix
+++ b/pkgs/by-name/ca/cargo-c/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-c";
   version = "0.10.22";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     inherit (finalAttrs) pname;
     version = "${finalAttrs.version}+cargo-${cargoVersion}";
