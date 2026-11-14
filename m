From: "Dmitry Sergeevich" <60954499+desmitry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: fix flaky keyutils tests
Date: Sat, 14 Nov 2026 09:35:55 +0000
Message-ID: <588046.patch.99f781ac936d@nixpkgs.nixlore.dev>
In-Reply-To: <588046@nixpkgs.nixlore.dev>
References: <588046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588046/commits/99f781ac936deaa412f7519a4c7cd21fb1ffd122
X-GitHub-Login: desmitry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udiskie/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index b1034233a818..d1bc660291fe 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -2,6 +2,7 @@
   lib,
   asciidoc,
   fetchFromGitHub,
+  fetchpatch,
   gobject-introspection,
   gtk3,
   installShellFiles,
@@ -31,6 +32,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   patches = [
     ./locale-path.patch
+    # Fix random test failures: keyutils.read_key cut key ID lists at NUL bytes
+    # https://github.com/coldfix/udiskie/pull/362
+    (fetchpatch {
+      url = "https://github.com/coldfix/udiskie/commit/c867015c8e5886de80d7be790d63dc88ff7d535f.patch";
+      hash = "sha256-3+gxvADS9M14HpzF+6MAQCRFxdQwlj0ELSoC/UGoDiA=";
+    })
   ];
 
   postPatch = ''
