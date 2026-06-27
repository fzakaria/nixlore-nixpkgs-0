From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Sat, 27 Jun 2026 11:36:25 +0000
Message-ID: <519065.c4817202025@nixpkgs.nixlore.dev>
In-Reply-To: <519065@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#issuecomment-4817202025
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this doesn't build on `aarch64-darwin`, because the gcc-15.3.0 iains patches don't apply properly to gcc-15.2.0. Rebasing this onto #531338 gives a different build failure, because the libgcc-darwin-detection patch fails to apply atop the 15.3.0 iains patchset. This isn't a problem with gcc14/16. Investigating the packages, it seems they removed the extra case in the match for `x86_64-darwin`, so modifying the patch to this makes it apply (to gcc-15.3.0):
```diff
--- a/libgcc/config.host
+++ b/libgcc/config.host
@@ -236,7 +236,7 @@ ;;
   esac
   tmake_file="$tmake_file t-slibgcc-darwin"
   case ${host} in
-    *-*-darwin2*)
+    *-*-darwin2* | *-*-darwin)
       tmake_file="t-darwin-min-11 $tmake_file"
       ;;
     *-*-darwin1[89]*)
```

Edit: With this patch applied, gnat15 builds as expected, and builds projects as expected, specifically `ghdl-llvm`, and it's tests.
