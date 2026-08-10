From: "lorenzolfm" <lorenzolfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 19:47:31 +0000
Message-ID: <549066.c5245168648@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#issuecomment-5245168648
X-GitHub-Login: lorenzolfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this @hatch01. I've been running the 2.5.3 derivation from this PR on my NixOS 25.11 and it works well, but I hit one missing native library that breaks QR code scanning.

### Symptom

Opening any QR scanner (e.g. Keystore → Scan) fails with:

ERROR [JavaFX Application Thread] c.s.s.w.KeystoreController [null:-1] Error scanning QR
java.lang.UnsatisfiedLinkError: unresolved symbol: zbar_image_create

### Cause

QR decoding in 2.5.3 goes through io.github.doblon8.jzbar, which does System.loadLibrary("zbar") followed by SymbolLookup.loaderLookup(). libzbar.so does ship in the upstream tarball at lib/runtime/lib/, but the native-libs copy step only picks up three of the runtime libs, so it never lands on LD_LIBRARY_PATH.


### Fix

 ```diff
# Provide native libs for LD_LIBRARY_PATH
mkdir native-libs
cp lib/runtime/lib/libargon2.so \
 lib/runtime/lib/libbwt_jni.so \
lib/runtime/lib/libopenpnp-capture.so \
+lib/runtime/lib/libzbar.so \
native-libs/
chmod ugo+x native-libs/*.so
 ```
