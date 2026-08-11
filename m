From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages.enchant: add enchant_2 dependency
Date: Tue, 11 Aug 2026 08:35:22 +0000
Message-ID: <551411.patch.2efbc4b5e591@nixpkgs.nixlore.dev>
In-Reply-To: <551411@nixpkgs.nixlore.dev>
References: <551411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551411/commits/2efbc4b5e591e3096f2abb02cd5ff3ee5ce7d069
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index c4ebf589f0cf..1b29065a45e2 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -77,6 +77,9 @@ let
       dbd-mysql = super.dbd-mysql.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.mariadb.client ];
       });
+      enchant = super.enchant.overrideLispAttrs (o: {
+        nativeLibs = [ pkgs.enchant_2 ];
+      });
       lla = super.lla.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.openblas ];
       });
