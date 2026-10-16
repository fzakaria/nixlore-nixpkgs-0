From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.getent: fix outdated patch
Date: Fri, 16 Oct 2026 22:17:51 +0000
Message-ID: <575008.patch.b1b2a77e1054@nixpkgs.nixlore.dev>
In-Reply-To: <575008@nixpkgs.nixlore.dev>
References: <575008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575008/commits/b1b2a77e1054d3d2a379f77364430f7d78dae1c4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in a870c0a31ac75bddb5a19853f6f8099a82241678.

Assisted-by: Pi (Claude Opus 5.5)
---
 .../bsd/netbsd/pkgs/getent/getent.patch       | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/getent/getent.patch b/pkgs/os-specific/bsd/netbsd/pkgs/getent/getent.patch
index 18258b648618..be9401dad8b7 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/getent/getent.patch
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/getent/getent.patch
@@ -1,8 +1,8 @@
 Author: Matthew Bauer
 Description: Remove unavailable getent databases
 Version: 7.1.2
---- a/usr.bin/getent/getent.c	2018-04-16 13:33:49.000000000 -0500
-+++ b/usr.bin/getent/getent.c	2018-04-16 13:29:30.000000000 -0500
+--- a/usr.bin/getent/getent.c
++++ b/usr.bin/getent/getent.c
 @@ -42,7 +42,6 @@
  #include <grp.h>
  #include <limits.h>
@@ -57,10 +57,12 @@ Version: 7.1.2
  	{	"services",	services,	},
  	{	"shells",	shells,		},
  
-@@ -195,49 +177,6 @@
+@@ -193,49 +175,6 @@
+ 		curpref = sep;
+ 	}
  	(void)printf("\n");
- }
- 
+-}
+-
 -
 -		/*
 -		 * ethers
@@ -102,11 +104,9 @@ Version: 7.1.2
 -		}
 -	}
 -	return rv;
--}
--
+ }
+ 
  		/*
- 		 * group
- 		 */
 @@ -298,7 +237,7 @@
  hosts(int argc, char *argv[])
  {
@@ -177,7 +177,7 @@ Version: 7.1.2
  		 * networks
  		 */
  
-@@ -464,227 +361,6 @@
+@@ -464,228 +361,7 @@
  	return rv;
  }
  
@@ -361,7 +361,7 @@ Version: 7.1.2
 -					if (cap) {
 -						capprint(cap);
 -						break;
--					} 
+-					}
 -				}
 -				if (j == sizeof(sfx) - 1)
 -					printf("false\n");
@@ -372,7 +372,7 @@ Version: 7.1.2
 -	return rv;
 -}
 -
--		/*
+ 		/*
 -		 * gettytab
 -		 */
 -
@@ -402,9 +402,10 @@ Version: 7.1.2
 -	return handlecap(_PATH_DISKTAB, argc, argv);
 -}
 -
- 		/*
+-		/*
  		 * protocols
  		 */
+ 
 @@ -726,47 +402,6 @@
  }
  
@@ -418,7 +419,7 @@ Version: 7.1.2
 -	struct rpcent	*re;
 -	unsigned long	id;
 -	int		i, rv;
--	
+-
 -	assert(argc > 1);
 -	assert(argv != NULL);
 -
