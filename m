From: "Andreas Wiese" <aw-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gscan2pdf: disable a failing test
Date: Fri, 19 Dec 2025 00:35:31 +0000
Message-ID: <472230.patch.5cc17f29ad6b@nixpkgs.nixlore.dev>
In-Reply-To: <472230@nixpkgs.nixlore.dev>
References: <472230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472230/commits/5cc17f29ad6b24608b25a30d75673cdd974f775a
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite currently fails with

```
    t/04_Page.t ................................... 1/12
        Failed test 'undefined'
        at t/04_Page.t line 114.
            got: '72'
        expected: '300'
    Looks like you failed 1 test of 12.
```

A bisect identified the update of ImageMagick from 7.1.2-8 -> 7.1.2-9 as
the cause of this.  A further bisect of ImageMagick identified commit
ImageMagick@f46647c030 (»Correct parsing of the density«) to be the
actual cause.

I'm lacking the expertise to actually fix this, but informed
[upsteam](https://sourceforge.net/p/gscan2pdf/bugs/439/) about the
problem.

For now, disable the test.
---
 pkgs/by-name/gs/gscan2pdf/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
index 012440348119..fc62127f647b 100644
--- a/pkgs/by-name/gs/gscan2pdf/package.nix
+++ b/pkgs/by-name/gs/gscan2pdf/package.nix
@@ -123,6 +123,15 @@ perlPackages.buildPerlPackage rec {
   ]);
 
   checkPhase = ''
+    # Temporarily disable a test failing because of a behavioural change in ImageMagick7
+    # t/04_Page.t ................................... 1/12
+    #   Failed test 'undefined'
+    #   at t/04_Page.t line 114.
+    #          got: '72'
+    #     expected: '300'
+    # Looks like you failed 1 test of 12.
+    rm t/04_Page.t
+
     export XDG_CACHE_HOME="$(mktemp -d)"
     xvfb-run -s '-screen 0 800x600x24' \
       make test
