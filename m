From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Tue, 07 Apr 2026 08:31:23 +0000
Message-ID: <500850.c4197629032@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4197629032
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran nixpkgs-review but forgot to pass the flag to have it post its results, but `transmission_4-mac` built just fine, only `transmission_4-qt` failed for me (on aarch64-darwin). I have `sandbox = relaxed`, and I'm using Lix 2.95.1 if that make a difference (though I don't remember there being any sandbox changes lately). I'm really curious why we're getting different behavior here. I suppose it's possible that it's simply nondeterministic and potentially caused by parallel building, though I wouldn't expect that given the error message in question. Also my `transmission_4-qt` error is curious, it looks like

`transmisson_4-qt` error logs
```
Undefined symbols for architecture arm64:
  "_CGBitmapContextCreate", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
  "_CGColorSpaceCreateWithName", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
  "_CGContextDrawImage", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
  "_CGContextScaleCTM", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
  "_CGImageGetHeight", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
  "_CGImageGetWidth", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
  "_NSFontWeightRegular", referenced from:
      loadSFSymbol(QString, int) in NativeIconMac.mm.o
  "_OBJC_CLASS_$_NSColor", referenced from:
      objc-class-ref in NativeIconMac.mm.o
  "_OBJC_CLASS_$_NSImage", referenced from:
      objc-class-ref in NativeIconMac.mm.o
  "_OBJC_CLASS_$_NSImageSymbolConfiguration", referenced from:
      objc-class-ref in NativeIconMac.mm.o
  "_kCGColorSpaceSRGB", referenced from:
      bribri::CGImageToQImage(CGImage*) in NativeIconMac.mm.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
and also right before the error there's a bunch of lines that look like
```
ld: warning: object file (../libtransmission/libtransmission.a(webseed.cc.o)) was built for newer macOS version (14.0) than being linked (11.0)
```
