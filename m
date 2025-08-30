From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecm
Date: Sat, 30 Aug 2025 05:22:36 +0000
Message-ID: <437228.c3238962362@nixpkgs.nixlore.dev>
In-Reply-To: <437228@nixpkgs.nixlore.dev>
References: <437228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437228#issuecomment-3238962362
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for awesome job bisecting.

I propose following patch to `ecm`; with it  `ecm` builds and passes tests on my laptop.

```
diff --git a/pkgs/by-name/ec/ecm/package.nix b/pkgs/by-name/ec/ecm/package.nix
index 93d7b56c0d35..e73bb70b6d3a 100644
--- a/pkgs/by-name/ec/ecm/package.nix
+++ b/pkgs/by-name/ec/ecm/package.nix
@@ -26,8 +26,9 @@ stdenv.mkDerivation {
     substituteInPlace test.ecm --replace /bin/rm rm
   '';

-  # See https://trac.sagemath.org/ticket/19233
-  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-asm-redc";
+  configureFlags = [ "--enable-gmp-cflags=false" ]
+    # See https://trac.sagemath.org/ticket/19233
+    ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-asm-redc";

   buildInputs = [
     m4
```

I can replace `-std=c99` with `-std=gnu17` in `gmp`, but I don't like it. The whole beauty of C language is that it has stable ABI.

@roconnor Any input on this?
