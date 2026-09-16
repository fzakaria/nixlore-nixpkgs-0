From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scotch: 7.0.12 -> 7.0.18
Date: Wed, 16 Sep 2026 03:26:46 +0000
Message-ID: <550863.c5691585752@nixpkgs.nixlore.dev>
In-Reply-To: <550863@nixpkgs.nixlore.dev>
References: <550863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550863#issuecomment-5691585752
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream patch suggested by chatgpt, @nim65s can you help contact upstream for the issue mentioned above.
```
diff --git a/src/libscotch/arch_cmpltw.c b/src/libscotch/arch_cmpltw.c
index XXXXXXX..YYYYYYY 100644
--- a/src/libscotch/arch_cmpltw.c
+++ b/src/libscotch/arch_cmpltw.c
@@ -458,7 +458,7 @@ archCmpltwArchBuild2 (
     if (veloval <= 0) {                        /* Target weights cannot be negative nor null */
       errorPrint ("archCmpltwArchBuild2: invalid parameters (2)");
-      memFree (velotab);
+      memFree (vecwtab);
       return (1);
     }

@@ -671,6 +671,7 @@ archCmpltwsDomTerm (
 
   domnptr->vertmin = domnnum;                  /* Set the domain */
   domnptr->vertnbr = 1;
+  domnptr->veloval = archptr->velotab[domnnum].veloval;
 
   return (0);
 }
```
