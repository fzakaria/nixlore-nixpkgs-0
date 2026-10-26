From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_3_5: disable afalg engine
Date: Mon, 26 Oct 2026 08:18:26 +0000
Message-ID: <579040.c6411395420@nixpkgs.nixlore.dev>
In-Reply-To: <579040@nixpkgs.nixlore.dev>
References: <579040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579040#issuecomment-6411395420
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to just disable the engine for OpenSSL < 4.0. Like:
```diff
@@ -228,7 +219,11 @@ let
       # We select KTLS here instead of the configure-time detection (which we patch out).
       # KTLS should work on FreeBSD 13+ as well, so we could enable it if someone tests it.
       ++ lib.optional (lib.versionAtLeast version "3.0.0" && enableKTLS) "enable-ktls"
-      ++ lib.optional (lib.versionAtLeast version "1.1.1" && stdenv.hostPlatform.isAarch64) "no-afalgeng"
+      # Linux kernel starting with 7.3 restricts the access to AF_ALG
+      # and probably will drop this interface in the future.
+      # 4.0 and above dropped it along with engine support in
+      # https://github.com/openssl/openssl/commit/2db3f8cf8b432f0c39b619dd92269a732256449e
+      ++ lib.optional (lib.versionOlder version "4.0") "no-afalgeng"
       # OpenSSL needs a specific `no-shared` configure flag.
       # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
       # for a comprehensive list of configuration options.
```
