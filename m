From: "Yoshiaki Kawazu" <kawazzz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] refactor: use finalAttrs pattern and add changelog
Date: Fri, 09 Jan 2026 12:29:37 +0000
Message-ID: <478393.patch.9c80c326bdea@nixpkgs.nixlore.dev>
In-Reply-To: <478393@nixpkgs.nixlore.dev>
References: <478393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478393/commits/9c80c326bdeac512eeb57c7775dba32e5d7315d6
X-GitHub-Login: kawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authsock-filter/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/authsock-filter/package.nix b/pkgs/by-name/au/authsock-filter/package.nix
index 6c483bf8dcc3..4989c308fdd1 100644
--- a/pkgs/by-name/au/authsock-filter/package.nix
+++ b/pkgs/by-name/au/authsock-filter/package.nix
@@ -4,14 +4,14 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "authsock-filter";
   version = "0.1.39";
 
   src = fetchFromGitHub {
     owner = "kawaz";
     repo = "authsock-filter";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-jr5i25PZZwDwik7EB5Npxe4e6xS7hk8+hMdhFZ1+lGg=";
   };
 
@@ -20,9 +20,10 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "SSH agent proxy with filtering and logging";
     homepage = "https://github.com/kawaz/authsock-filter";
+    changelog = "https://github.com/kawaz/authsock-filter/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kawaz ];
     mainProgram = "authsock-filter";
     platforms = lib.platforms.unix;
   };
-}
+})
