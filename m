From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.makeExtensibleWithCustomName: provide __overriders
Date: Thu, 23 Oct 2025 19:02:17 +0000
Message-ID: <454997.patch.cbdd103ee958@nixpkgs.nixlore.dev>
In-Reply-To: <454997@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997/commits/cbdd103ee958dbdbdca8634ca8080a020c1a419c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index c80a7f72eba8..c3082a0aee98 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -454,6 +454,7 @@ rec {
       (rattrs self)
       // {
         ${extenderName} = f: makeExtensibleWithCustomName extenderName (extends f rattrs);
+        __overriders = [ extenderName ];
       }
     );
 
