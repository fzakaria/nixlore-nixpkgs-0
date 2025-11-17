From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/knot: fix incomplete settings sections (external + clear)
Date: Mon, 17 Nov 2025 22:19:10 +0000
Message-ID: <462715.patch.107177ec1c15@nixpkgs.nixlore.dev>
In-Reply-To: <462715@nixpkgs.nixlore.dev>
References: <462715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462715/commits/107177ec1c15065686f170dd2887f3a6b04acba2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/knot.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index a9a6b2800d88..4cfdd9dab0b1 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -63,9 +63,12 @@ let
           "submission"
           "dnskey-sync"
           "policy"
+          "external"
+          # mod-* is above
           "template"
           "zone"
           "include"
+          "clear"
         ];
       secsCheck =
         let
