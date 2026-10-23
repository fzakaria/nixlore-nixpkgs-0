From: "Ohin Taylor" <kazani@kazani.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: include perl as buildInput only when withPerl is enabled
Date: Fri, 23 Oct 2026 10:15:20 +0000
Message-ID: <577746.patch.6fc36d97bb0f@nixpkgs.nixlore.dev>
In-Reply-To: <577746@nixpkgs.nixlore.dev>
References: <577746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577746/commits/6fc36d97bb0f568fd03ba9294ab6197239a49c96
X-GitHub-Login: kazani-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 0f0b6a032c62..17c29bff7ef3 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -114,12 +114,12 @@ mkDerivation {
     pcre2
     libxml2
     libxslt
-    perl
   ]
   ++ buildInputs
   ++ mapModules "buildInputs"
   ++ lib.optional withGeoIP geoip
-  ++ lib.optional withImageFilter gd;
+  ++ lib.optional withImageFilter gd
+  ++ lib.optional withPerl perl;
 
   dontAddStaticConfigureFlags = true;
 
