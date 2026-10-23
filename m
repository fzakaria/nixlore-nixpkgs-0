From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] perseus: modernize
Date: Fri, 23 Oct 2026 07:24:33 +0000
Message-ID: <577695.patch.43fe5f15cb3a@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/43fe5f15cb3a0635a508f8b08ad36a7425f9e935
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perseus/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perseus/package.nix b/pkgs/by-name/pe/perseus/package.nix
index c508aec4ca8a..1ae0d30828ec 100644
--- a/pkgs/by-name/pe/perseus/package.nix
+++ b/pkgs/by-name/pe/perseus/package.nix
@@ -10,11 +10,14 @@ stdenv.mkDerivation {
   version = "4-beta";
   nativeBuildInputs = [ unzip ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   hardeningDisable = [ "stackprotector" ];
 
   src = fetchurl {
     url = "https://people.maths.ox.ac.uk/nanda/source/perseus_4_beta.zip";
-    sha256 = "sha256-cnkJEIC4tu+Ni7z0cKdjmLdS8QLe8iKpdA8uha2MeSU=";
+    hash = "sha256-cnkJEIC4tu+Ni7z0cKdjmLdS8QLe8iKpdA8uha2MeSU=";
   };
 
   sourceRoot = ".";
