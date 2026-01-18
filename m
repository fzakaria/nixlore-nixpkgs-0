From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] constrict: Rely on libglycin setup hook
Date: Sun, 18 Jan 2026 17:57:31 +0000
Message-ID: <481377.patch.8f65f5245db4@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/8f65f5245db43d135a65b5db5cd649f205ad9ed0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for loaders discovery.
---
 pkgs/by-name/co/constrict/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
index 1b67ad4e28c3..caf6b88dbe7b 100644
--- a/pkgs/by-name/co/constrict/package.nix
+++ b/pkgs/by-name/co/constrict/package.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     libadwaita
     libglycin
     libglycin-gtk4
+    glycin-loaders
   ];
 
   dependencies = [
@@ -62,7 +63,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   preFixup = ''
     makeWrapperArgs+=(
       ''${gappsWrapperArgs[@]}
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
       --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
     )
   '';
