From: "Honbra" <me@honbra.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: apply hotfix for Innertube 400 errors fixes #544966 https://github.com/iv-org/invidious/issues/5817
Date: Thu, 23 Jul 2026 21:03:31 +0000
Message-ID: <545029.patch.8536d93ef6c9@nixpkgs.nixlore.dev>
In-Reply-To: <545029@nixpkgs.nixlore.dev>
References: <545029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545029/commits/8536d93ef6c9f00be8a10080f92928180fc34b32
X-GitHub-Login: HonbraDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iv-org/invidious/commit/30c0656a93ff196aa50a7f820afaf68f9994c809
https://github.com/iv-org/invidious/commit/adfec7646b80ab3e68d7e854730986b46726bff9
---
 pkgs/by-name/in/invidious/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 57d6250fee35..46603238aad9 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -49,6 +49,19 @@ crystal.buildCrystalPackage rec {
       url = "https://github.com/iv-org/invidious/commit/77ad41678b45c4f6815940123f1796fc51259f45.patch?full_index=1";
       hash = "sha256-0pf6eu0ckQ2gYHLr2tEDy+1dvAhVjepG26kuxuHbZl8=";
     })
+    # fix Innertube 400 errors (block by YouTube) by changing the reported client version
+    # https://github.com/iv-org/invidious/issues/5817
+    # remove with the first release containing these two commits
+    (fetchpatch2 {
+      name = "innertube-400-hotfix-1.patch";
+      url = "https://github.com/iv-org/invidious/commit/30c0656a93ff196aa50a7f820afaf68f9994c809.patch?full_index=1";
+      hash = "sha256-7tbGlv3UzqqHrpmieV8t+RDQ2ItMqr3NBRo4hmkiuTg=";
+    })
+    (fetchpatch2 {
+      name = "innertube-400-hotfix-2.patch";
+      url = "https://github.com/iv-org/invidious/commit/adfec7646b80ab3e68d7e854730986b46726bff9.patch?full_index=1";
+      hash = "sha256-hLKBgXhFUnizEt7nucgVP8bSlSa/e6+Ehql84S/VtIY=";
+    })
   ];
 
   postPatch =
