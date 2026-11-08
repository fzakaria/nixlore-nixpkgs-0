From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dusklight: fix build
Date: Sun, 08 Nov 2026 19:05:28 +0000
Message-ID: <585052.patch.e79bb18ba09d@nixpkgs.nixlore.dev>
In-Reply-To: <585052@nixpkgs.nixlore.dev>
References: <585052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585052/commits/e79bb18ba09d6cc1ff531f86548ce59266eadf12
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dusklight/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/du/dusklight/package.nix b/pkgs/by-name/du/dusklight/package.nix
index d076d056faaf..765037902067 100644
--- a/pkgs/by-name/du/dusklight/package.nix
+++ b/pkgs/by-name/du/dusklight/package.nix
@@ -88,6 +88,8 @@ let
       rm build.rs
     '';
     cargoHash = "sha256-LH6AC5vCpLHhjTP6GMhxczB+sQT0Y7z6D1VJRPdswDI=";
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ zstd ];
     meta = {
       description = "Symbol exports and link manifest generator for game modding";
       mainProgram = "symgen";
