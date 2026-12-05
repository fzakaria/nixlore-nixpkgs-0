From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uthash: enable strictDeps, structuredAttrs, use tag/hash
Date: Sat, 05 Dec 2026 16:23:49 +0000
Message-ID: <598001.patch.bf7decb3e94e@nixpkgs.nixlore.dev>
In-Reply-To: <598001@nixpkgs.nixlore.dev>
References: <598001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598001/commits/bf7decb3e94e9b54cd821acb8447c3c638b9da90
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/uthash/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/uthash/package.nix b/pkgs/by-name/ut/uthash/package.nix
index 60296d2114d7..7202834ac0ad 100644
--- a/pkgs/by-name/ut/uthash/package.nix
+++ b/pkgs/by-name/ut/uthash/package.nix
@@ -12,10 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "troydhanson";
     repo = "uthash";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pEuBQVQSszuL7dIPZYSAyrr3tf6BTc/NWMBoFESCYkw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pEuBQVQSszuL7dIPZYSAyrr3tf6BTc/NWMBoFESCYkw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   doCheck = true;
   nativeCheckInputs = [ perl ];
   checkTarget = "all";
