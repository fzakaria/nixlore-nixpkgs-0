From: "Francesco Pompo" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Make flags a list and use lib.optionalString
Date: Sat, 02 May 2026 15:54:43 +0000
Message-ID: <515902.patch.68292e143dfb@nixpkgs.nixlore.dev>
In-Reply-To: <515902@nixpkgs.nixlore.dev>
References: <515902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515902/commits/68292e143dfbff8f3078bf26d152f66b7f6a8545
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tor.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
index 840e9fbe708a..3445d72fb037 100644
--- a/nixos/modules/services/networking/tor.nix
+++ b/nixos/modules/services/networking/tor.nix
@@ -24,16 +24,12 @@ let
   buildSet = type: flags: name: elements: ''
     set ${name} {
       type ${type}
-      ${if flags != null then "flags ${flags}" else ""}
-
-      ${lib.optionalString (elements != [ ])
-
-        "elements = { ${lib.concatStringsSep "," elements} }"
-      }
+      ${lib.optionalString (flags != [ ]) "flags ${lib.concatStringsSep "," flags}"}
+      ${lib.optionalString (elements != [ ]) "elements = { ${lib.concatStringsSep "," elements} }"}
     }
   '';
 
-  buildSubnetsSet = buildSet "ipv4_addr" "interval";
+  buildSubnetsSet = buildSet "ipv4_addr" [ "interval" ];
 
 in
 {
