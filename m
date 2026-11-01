From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeshift-minimal: fix build
Date: Sun, 01 Nov 2026 06:46:17 +0000
Message-ID: <581663.patch.6f1a699c6079@nixpkgs.nixlore.dev>
In-Reply-To: <581663@nixpkgs.nixlore.dev>
References: <581663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581663/commits/6f1a699c607960e39ee08c358d61b754091ec87b
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/timeshift/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
index 781741e5984e..1c9829044062 100644
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ b/pkgs/applications/backup/timeshift/wrapper.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation {
 
   preFixup = ''
     makeWrapperArgs=(
-      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
+      ${lib.optionalString (runtimeDeps != [ ]) "--prefix PATH : ${lib.makeBinPath runtimeDeps}"}
     )
     gappsWrapperArgs+=(
       # Thumbnailers
