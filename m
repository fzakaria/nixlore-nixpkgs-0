From: "AIV" <aiv-tmc@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixport: fix nixpkgs-vet
Date: Sun, 08 Nov 2026 12:15:45 +0000
Message-ID: <584924.patch.b5068f238635@nixpkgs.nixlore.dev>
In-Reply-To: <584924@nixpkgs.nixlore.dev>
References: <584924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584924/commits/b5068f23863543bf80b9169515d18a5d6b4ea7f7
X-GitHub-Login: aiv-tmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixport/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixport/package.nix b/pkgs/by-name/ni/nixport/package.nix
index 985dbcdc8eaf..ae6f9aa87e23 100644
--- a/pkgs/by-name/ni/nixport/package.nix
+++ b/pkgs/by-name/ni/nixport/package.nix
@@ -18,6 +18,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixport";
   version = "0.2.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "aiv-tmc";
     repo = "nixport";
