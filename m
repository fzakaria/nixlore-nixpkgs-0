From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.XMLLibXML: patch for CVE-2026-8177
Date: Sun, 10 May 2026 21:00:33 +0000
Message-ID: <518848.patch.fe3562b0772a@nixpkgs.nixlore.dev>
In-Reply-To: <518848@nixpkgs.nixlore.dev>
References: <518848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518848/commits/fe3562b0772a42584698bb1a71550c1e0f5527d0
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 28a2d504dec8..f3c42fbf318c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38733,6 +38733,11 @@ with self;
       ]
     );
     patches = [
+      (fetchpatch {
+        name = "CVE-2026-8177.patch";
+        url = "https://github.com/cpan-authors/XML-LibXML/commit/15652bd905a6c9dda59a81b14d4766adbbae2ea8.patch";
+        hash = "sha256-YGKpWfbsoeHKrhUyPyPQZ2cMUWKj2+tfo71naMAhCvc=";
+      })
       # https://github.com/shlomif/perl-XML-LibXML/pull/87
       ../development/perl-modules/XML-LibXML-fix-tests-libxml-2.13.0.patch
     ];
