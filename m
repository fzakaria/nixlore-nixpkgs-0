From: "marcg" <marcgrec@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf2image: patch remaining poppler_path defaults
Date: Tue, 15 Sep 2026 15:44:17 +0000
Message-ID: <563612.patch.35e6d50e257b@nixpkgs.nixlore.dev>
In-Reply-To: <563612@nixpkgs.nixlore.dev>
References: <563612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563612/commits/35e6d50e257bea832c276b0bf3f5d78b627eb1f9
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing substituteInPlace was not matching all instances where the
`poppler_path` argument appeared.

This affects the signatures of `pdfinfo_from_path`,
`pdfinfo_from_bytes`, `_get_command_path` and `_get_poppler_version`.
---
 pkgs/development/python-modules/pdf2image/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pdf2image/default.nix b/pkgs/development/python-modules/pdf2image/default.nix
index b18981d2ab62..5347ffbb5d08 100644
--- a/pkgs/development/python-modules/pdf2image/default.nix
+++ b/pkgs/development/python-modules/pdf2image/default.nix
@@ -20,7 +20,9 @@ buildPythonPackage rec {
     # replace all default values of paths to poppler-utils
     substituteInPlace pdf2image/pdf2image.py \
       --replace-fail 'poppler_path: Union[str, PurePath] = None' \
-                     'poppler_path: Union[str, PurePath] = "${poppler-utils}/bin"'
+                     'poppler_path: Union[str, PurePath] = "${poppler-utils}/bin"' \
+      --replace-fail 'poppler_path: str = None' \
+                     'poppler_path: str = "${poppler-utils}/bin"'
   '';
 
   propagatedBuildInputs = [ pillow ];
