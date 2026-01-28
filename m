From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rapidfuzz: support Taskflow 4.0.0
Date: Wed, 28 Jan 2026 04:55:41 +0000
Message-ID: <484624.patch.8060119a291a@nixpkgs.nixlore.dev>
In-Reply-To: <484624@nixpkgs.nixlore.dev>
References: <484624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484624/commits/8060119a291aeb417e0edb6ac2d2ef4b2eb3418a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index ade8f0740fa1..fc42fdb4fa21 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -35,6 +35,12 @@ buildPythonPackage rec {
       url = "https://github.com/rapidfuzz/RapidFuzz/commit/0ef2a4980c41b852283e6db7a747a1632307c75e.patch";
       hash = "sha256-xb+J3PXwD51lZqIJcTzPJWrT/oqrIXxh1cLp91DhIPg=";
     })
+    # https://github.com/rapidfuzz/RapidFuzz/pull/470
+    (fetchpatch {
+      name = "support-taskflow-4.0.0.patch";
+      url = "https://github.com/rapidfuzz/RapidFuzz/commit/4b794e6168d98fff4c518a64c4d809238b17d8fe.patch";
+      hash = "sha256-F4gwV4ewcHfR7ptcEVAvbiNFIvXqFCIM/Qk8giv4jAc=";
+    })
   ];
 
   postPatch = ''
