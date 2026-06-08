From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] immudb: modernize
Date: Mon, 08 Jun 2026 15:36:01 +0000
Message-ID: <529570.patch.b6973f1c8acd@nixpkgs.nixlore.dev>
In-Reply-To: <529570@nixpkgs.nixlore.dev>
References: <529570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529570/commits/b6973f1c8acd175a9616d833456140427ae978fa
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immudb/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immudb/package.nix b/pkgs/by-name/im/immudb/package.nix
index 86bbeafb30b1..2c94ce05f754 100644
--- a/pkgs/by-name/im/immudb/package.nix
+++ b/pkgs/by-name/im/immudb/package.nix
@@ -20,8 +20,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "codenotary";
     repo = "immudb";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YL6L3WqazzdpXQiLGnuQ7ZRKzmx2Z8C9raFXkN1D1Zk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YL6L3WqazzdpXQiLGnuQ7ZRKzmx2Z8C9raFXkN1D1Zk=";
   };
 
   postPatch = ''
@@ -64,9 +64,13 @@ buildGoModule (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/codenotary/immudb/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Immutable database based on zero trust, SQL and Key-Value, tamperproof, data change history";
     homepage = "https://github.com/codenotary/immudb";
-    license = lib.licenses.asl20;
+    license = with lib.licenses; [
+      asl20
+      bsl11
+    ];
     maintainers = [ ];
   };
 })
