From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.JSON: respect PERL_JSON_BACKEND when cross-building
Date: Sat, 28 Nov 2026 18:28:41 +0000
Message-ID: <594667.patch.211210f38d42@nixpkgs.nixlore.dev>
In-Reply-To: <594667@nixpkgs.nixlore.dev>
References: <594667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594667/commits/211210f38d42ca09530c1bdd7bce921c9ebb322b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 665328c52b4b..6a40d49177df 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18568,10 +18568,10 @@ with self;
     };
     # Force core provided JSON::PP backend when cross building since dynamic
     # loading attempts of other backends presumably fail
-    preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    preConfigure = lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
       substituteInPlace lib/JSON.pm \
         --replace-fail 'my $backend = exists $ENV{PERL_JSON_BACKEND} ? $ENV{PERL_JSON_BACKEND} : 1;' \
-                       'my $backend = "JSON::PP";'
+                       'my $backend = exists $ENV{PERL_JSON_BACKEND} ? $ENV{PERL_JSON_BACKEND} : "JSON::PP";'
     '';
     buildInputs = [ TestPod ];
     meta = {
