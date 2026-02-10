From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: copy monaco editor files into asset dir
Date: Tue, 10 Feb 2026 01:32:30 +0000
Message-ID: <488921.patch.0abf0b9731f9@nixpkgs.nixlore.dev>
In-Reply-To: <488921@nixpkgs.nixlore.dev>
References: <488921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488921/commits/0abf0b9731f9db6c5d504e024459b119db64b944
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/web.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/web.nix b/pkgs/by-name/fr/frigate/web.nix
index 4d355f864cb5..9986a5950757 100644
--- a/pkgs/by-name/fr/frigate/web.nix
+++ b/pkgs/by-name/fr/frigate/web.nix
@@ -32,6 +32,11 @@ buildNpmPackage {
 
   npmDepsHash = "sha256-CrK/6BaKmKIxlohEZdGEEKJkioszBUupyKQx4nBeLqI=";
 
+  postBuild = ''
+    mv dist/monacoeditorwork/* dist/assets/
+    rmdir dist/monacoeditorwork
+  '';
+
   installPhase = ''
     cp -rv dist/ $out
   '';
