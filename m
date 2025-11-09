From: "Nikita Krasnov" <nikita.nikita.krasnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.XMLSAX: fix cross-compilation
Date: Sun, 09 Nov 2025 01:23:41 +0000
Message-ID: <459929.patch.b7d99ae3e3b3@nixpkgs.nixlore.dev>
In-Reply-To: <459929@nixpkgs.nixlore.dev>
References: <459929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459929/commits/b7d99ae3e3b305888b5dbad498f09fe56a4ceed7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
perl -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
```

This line is already being executed in Makefile.PL, but it directly
calls Perl binary [1] and thus has to be substituted with a cross
version. Moreover, we now have to use the emulator.

[1] https://metacpan.org/release/GRANTM/XML-SAX-1.02/source/Makefile.PL#L56

(cherry picked from commit e850369989fb0748b686e49b84e97f9b43dec9d1)
---
 pkgs/top-level/perl-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index cfc52eeb00f3..2b68326c769c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38718,8 +38718,9 @@ with self;
       XMLNamespaceSupport
       XMLSAXBase
     ];
-    postInstall = ''
-      perl -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
+    postPatch = ''
+      substituteInPlace Makefile.PL \
+        --replace-fail "\$(PERL)" "${lib.getExe buildPackages.perl}"
     '';
     meta = {
       description = "Simple API for XML";
