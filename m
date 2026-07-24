From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtkwave: strcpy bounds checking failure
Date: Fri, 24 Jul 2026 05:49:04 +0000
Message-ID: <544994.c5066580521@nixpkgs.nixlore.dev>
In-Reply-To: <544994@nixpkgs.nixlore.dev>
References: <544994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544994#issuecomment-5066580521
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another instance of the bounds checkers not liking the C90 struct hack then. This also happened in another older C codebase I was working with, Magic, though it only affected Darwin platforms: https://github.com/RTimothyEdwards/magic/pull/531

What I had to do with Magic was turn them into C99-style flexible array members, i.e., those that do not explicitly declare a size for the flexible array element at the end of the struct (I did test a judy overlay just now with this patch and it did work):

```patch
diff --git a/src/JudySL/JudySL.c b/src/JudySL/JudySL.c
index d7314a7..6252bab 100644
--- a/src/JudySL/JudySL.c
+++ b/src/JudySL/JudySL.c
@@ -184,12 +184,12 @@
 typedef struct SHORCUTLEAF
 {
     Pvoid_t   scl_Pvalue;               // callers value area.
-    uint8_t   scl_Index[WORDSIZE];      // base Index string.
+    uint8_t   scl_Index[];              // base Index string.
 } scl_t  , *Pscl_t;
 
 // overhead of the scl_Pvalue only, the scl_Index is calculate elsewhere
 
-#define STRUCTOVD       (sizeof(scl_t) - WORDSIZE)
+#define STRUCTOVD       (sizeof(scl_t))
 
 // How big to malloc a shortcut leaf; stringlen should already include the
 // trailing null char:
```

I'll prepare a PR.
