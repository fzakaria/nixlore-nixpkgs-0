From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] duckdb: add versionCheckHook
Date: Sat, 27 Dec 2025 17:42:56 +0000
Message-ID: <474603.patch.15f9e59be45d@nixpkgs.nixlore.dev>
In-Reply-To: <474603@nixpkgs.nixlore.dev>
References: <474603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474603/commits/15f9e59be45d19509e65fd938d28365541ff2744
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index c290d632a57d..2319a5576467 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -10,6 +10,7 @@
   unixODBC,
   withJdbc ? false,
   withOdbc ? false,
+  versionCheckHook,
 }:
 
 let
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   installCheckPhase =
     let
       excludes = map (pattern: "exclude:'${pattern}'") (
