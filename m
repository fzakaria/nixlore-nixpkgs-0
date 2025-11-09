From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: unpin bun
Date: Sun, 09 Nov 2025 19:55:22 +0000
Message-ID: <460138.patch.d5485055bbe8@nixpkgs.nixlore.dev>
In-Reply-To: <460138@nixpkgs.nixlore.dev>
References: <460138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460138/commits/d5485055bbe887289f1c526c7fc113def2eef4a1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index b284368643ee..ab7e65fab508 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -87,6 +87,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ./skip-npm-pack.patch
   ];
 
+  postPatch = ''
+    # don't require a specifc bun version
+    substituteInPlace packages/script/src/index.ts \
+      --replace-fail "if (process.versions.bun !== expectedBunVersion)" "if (false)"
+  '';
+
   configurePhase = ''
     runHook preConfigure
 
