From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] arpa2-leaf: Switch to gitUpdater
Date: Wed, 24 Jun 2026 19:15:20 +0000
Message-ID: <535045.patch.0206799dbd9b@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045/commits/0206799dbd9b1ee8312409ff154d37c7efd4e008
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpa2-leaf/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arpa2-leaf/package.nix b/pkgs/by-name/ar/arpa2-leaf/package.nix
index b0f34df9476b..1b8f9157e0a7 100644
--- a/pkgs/by-name/ar/arpa2-leaf/package.nix
+++ b/pkgs/by-name/ar/arpa2-leaf/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  gitUpdater,
   cmake,
   arpa2cm,
   quickder,
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     lillydap
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "LDAP Extended Attribute Filter";
