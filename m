From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx-sso: declare as deprecated
Date: Wed, 25 Nov 2026 09:09:55 +0000
Message-ID: <592946.patch.47701e10713d@nixpkgs.nixlore.dev>
In-Reply-To: <592946@nixpkgs.nixlore.dev>
References: <592946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592946/commits/47701e10713d13f7aacfa5c1a422ff0d0dc87371
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream repo is now read-only and a warning is shown in the README.md
---
 pkgs/by-name/ng/nginx-sso/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ng/nginx-sso/package.nix b/pkgs/by-name/ng/nginx-sso/package.nix
index 9bf2da06d3d4..bf371baff82e 100644
--- a/pkgs/by-name/ng/nginx-sso/package.nix
+++ b/pkgs/by-name/ng/nginx-sso/package.nix
@@ -33,5 +33,12 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ambroisie ];
     mainProgram = "nginx-sso";
+
+    problems = {
+      deprecated = {
+        message = "Upstream has archived this repository and no longer provides updates.";
+        urls = [ "https://github.com/Luzifer/nginx-sso/blob/master/README.md" ];
+      };
+    };
   };
 })
