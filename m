From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchyourlan: 2.1.3 -> 2.1.4
Date: Mon, 04 May 2026 17:56:32 +0000
Message-ID: <516587.patch.14fb43441f29@nixpkgs.nixlore.dev>
In-Reply-To: <516587@nixpkgs.nixlore.dev>
References: <516587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516587/commits/14fb43441f29ab13c62cda50205ed4bf0e781b76
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchyourlan/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
index 330b079bfb7d..667166d7be3a 100644
--- a/pkgs/by-name/wa/watchyourlan/package.nix
+++ b/pkgs/by-name/wa/watchyourlan/package.nix
@@ -8,22 +8,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "watchyourlan";
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "aceberg";
     repo = "WatchYourLAN";
     tag = finalAttrs.version;
-    hash = "sha256-TFqBuJHoHKJ/ftorgNG9JpiOrjSmqw+tHhaOYzoTeUM=";
+    hash = "sha256-bSjigrnZH4dztx0Ho4w7Mmi20eVysWwYKGT1hsxSAZg=";
   };
 
-  vendorHash = "sha256-3HxpKahFa8keM9wbNJ3anEBMCoEphaj5rOhydajtnY0=";
+  vendorHash = "sha256-ywNi0BIGU40kqWa2q3QqR/LCohdlmUThCrdVQhD1wGU=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  sourceRoot = "${finalAttrs.src.name}/backend";
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   postFixup = ''
