From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J: fails to launch on x64
Date: Sat, 06 Jun 2026 15:03:42 +0000
Message-ID: <527824.c4639341367@nixpkgs.nixlore.dev>
In-Reply-To: <527824@nixpkgs.nixlore.dev>
References: <527824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527824#issuecomment-4639341367
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IogaMaster looks like it's just a cosmetic error. If you run `1 + 1` it prints 2.

Maybe this patch could suppress the error:
```
diff --git a/jlibrary/system/main/stdlib.ijs b/jlibrary/system/main/stdlib.ijs
index 2bfe22f8..b95c9adc 100644
--- a/jlibrary/system/main/stdlib.ijs
+++ b/jlibrary/system/main/stdlib.ijs
@@ -51,7 +51,7 @@ UNXLIB=: ([: <;._1 ' ',]);._2 (0 : 0)
 )
 3 : 0^:((<UNAME)e.'Linux';'OpenBSD';'FreeBSD')''
 b=. (<UNAME)i.~'Linux';'OpenBSD';'FreeBSD'
-a=. 2!:0 ::(''"_) b{::'/sbin/ldconfig -p';'/sbin/ldconfig -r';'/sbin/ldconfig -r'
+a=. 2!:0 ::(''"_) b{::'/usr/sbin/ldconfig -p 2>/dev/null';'/sbin/ldconfig -r 2>/dev/null';'/sbin/ldconfig -r 2>/dev/null'
 if. #a1=. I. '/libc.so.' E. a do.
   UNXLIB=: (<({.~i.&(10{a.))}.a}.~{.a1) (<0,b)}UNXLIB
 end.
```
