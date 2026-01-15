From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turtle: add meld to runtime PATH
Date: Thu, 15 Jan 2026 22:48:14 +0000
Message-ID: <480503.patch.d8b4e4e98e3a@nixpkgs.nixlore.dev>
In-Reply-To: <480503@nixpkgs.nixlore.dev>
References: <480503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480503/commits/d8b4e4e98e3af357a3ff9b27a119768871d8ad10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turtle/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
index f23b8d2c76b8..1c7866aa8661 100644
--- a/pkgs/by-name/tu/turtle/package.nix
+++ b/pkgs/by-name/tu/turtle/package.nix
@@ -58,7 +58,10 @@ python3Packages.buildPythonApplication rec {
   dontWrapPythonPrograms = true;
 
   postFixup = ''
-    makeWrapperArgs+=(''${gappsWrapperArgs[@]})
+    makeWrapperArgs+=(
+      ''${gappsWrapperArgs[@]}
+      --prefix PATH : ${lib.makeBinPath [ meld ]}
+    )
     wrapPythonPrograms
   ''
   # Dialogs are not imported, but executed. The same does
