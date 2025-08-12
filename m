From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kcc: run 'nix fmt'
Date: Tue, 12 Aug 2025 05:50:59 +0000
Message-ID: <432998.patch.6247a0b68c9e@nixpkgs.nixlore.dev>
In-Reply-To: <432998@nixpkgs.nixlore.dev>
References: <432998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432998/commits/6247a0b68c9e93140c6739c6eb0d1138285fd0a2
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 737357e62116..aea5e8f2a45e 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -46,13 +46,12 @@ python3.pkgs.buildPythonApplication rec {
   # Note: python scripts wouldn't get wrapped anyway, but let's be explicit about it
   dontWrapQtApps = true;
 
-  makeWrapperArgs =
-    [
-      "\${qtWrapperArgs[@]}"
-    ]
-    ++ lib.optionals archiveSupport [
-      ''--prefix PATH : ${lib.makeBinPath [ p7zip ]}''
-    ];
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ]
+  ++ lib.optionals archiveSupport [
+    ''--prefix PATH : ${lib.makeBinPath [ p7zip ]}''
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/kcc-c2e";
