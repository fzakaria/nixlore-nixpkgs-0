From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] hello.src: Restore
Date: Sat, 11 Apr 2026 15:42:01 +0000
Message-ID: <509008.patch.eb3264d087e9@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/eb3264d087e94c4aa01c70b23f9c4ac0033f87b4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index d26b31a739e8..8f7b7b85a3ef 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -46,6 +46,11 @@ mkPackage (
 
           run = callPackage ./test.nix { hello = this.public; };
         };
+        # Other packages and tests expect to reuse our src
+        /**
+          Fetched sources of GNU hello
+        */
+        inherit (this.setup) src;
       };
 
       meta = {
