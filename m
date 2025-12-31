From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butler: unbreak on gcc 15+
Date: Wed, 31 Dec 2025 14:52:20 +0000
Message-ID: <475623.patch.7da64610db4a@nixpkgs.nixlore.dev>
In-Reply-To: <475623@nixpkgs.nixlore.dev>
References: <475623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475623/commits/7da64610db4aa225d770f2d559ab09abc45402e2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the vendored code doesn’t compile in gnu23 mode

- See: #475479
---
 pkgs/by-name/bu/butler/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
index 53a2886aca52..946c59b51749 100644
--- a/pkgs/by-name/bu/butler/package.nix
+++ b/pkgs/by-name/bu/butler/package.nix
@@ -32,6 +32,9 @@ buildGoModule rec {
 
   vendorHash = "sha256-A6u7bKI7eoptkjBuXoQlLYHkEVtrl8aNnBb65k1bFno=";
 
+  # Needed due to vendored dependencies breaking in gnu23 mode.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     description = "Command-line itch.io helper";
     changelog = "https://github.com/itchio/butler/releases/tag/v${version}/CHANGELOG.md";
