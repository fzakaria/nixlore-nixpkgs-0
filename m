From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] searxng: check if we match the required dependencies
Date: Tue, 06 Oct 2026 14:00:41 +0000
Message-ID: <570891.patch.7fda6591154d@nixpkgs.nixlore.dev>
In-Reply-To: <570891@nixpkgs.nixlore.dev>
References: <570891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570891/commits/7fda6591154d9509340d203e213f62e4cd4fdab4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 0372eff44fef..1a1a35b27049 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -23,6 +23,15 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
+    # some of them will be fixed with https://github.com/NixOS/nixpkgs/pull/554025
+    sed -i requirements.txt \
+      -e 's/certifi==.*/certifi/' \
+      -e 's/lxml==.*/lxml/' \
+      -e 's/pygments==.*/pygments/' \
+      -e 's/curl_cffi==.*/curl_cffi/' \
+      -e 's/msgspec==.*/msgspec/' \
+      -e 's/typer==.*/typer/'
+
     substituteInPlace requirements.txt \
       --replace-fail "==" ">="
   '';
@@ -79,6 +88,10 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   doCheck = false;
 
   postInstall = ''
+    PYTHONPATH=${
+      python.withPackages (_: finalAttrs.passthru.dependencies)
+    }/${python.sitePackages} ${lib.getExe python.pkgs.pip} install --break-system-packages --dry-run --no-index -r requirements.txt
+
     # Create a symlink for easier access to static data
     mkdir -p $out/share
     ln -s ../${python.sitePackages}/searx/static $out/share/
