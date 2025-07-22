From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlformat_0_26_2: build with OCaml 5.2
Date: Tue, 22 Jul 2025 06:26:39 +0000
Message-ID: <427362.patch.814e6085f9ac@nixpkgs.nixlore.dev>
In-Reply-To: <427362@nixpkgs.nixlore.dev>
References: <427362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427362/commits/814e6085f9ac8a1f4553ac1107e6f4ec9b904f71
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval, which previously failed with:

```
ocamlformat 0.26.2 is not available for OCaml 5.3.0
```

(cherry picked from commit 46a4c640f05eb5f26e7951e11e5e7d9d425dfde1)
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c27a643d53e..66297b7165e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6019,9 +6019,12 @@ with pkgs;
     ocamlformat_0_26_1
     ;
 
+  inherit (ocaml-ng.ocamlPackages_5_2)
+    ocamlformat_0_26_2
+    ;
+
   inherit (ocamlPackages)
     ocamlformat # latest version
-    ocamlformat_0_26_2
     ocamlformat_0_27_0
     ;
 
