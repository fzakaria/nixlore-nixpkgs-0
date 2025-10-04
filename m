From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Darwin stdenvBootstrap fixes 2025-10
Date: Sat, 04 Oct 2025 18:22:50 +0000
Message-ID: <448523.c3368461090@nixpkgs.nixlore.dev>
In-Reply-To: <448523@nixpkgs.nixlore.dev>
References: <448523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448523#issuecomment-3368461090
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `freshBootstraptools.test` fix commit seemingly fixes the resource dir but doesn't actually fixes the error

log
```
clang version 21.1.1
Target: x86_64-apple-darwin24.6.0
Thread model: posix
InstalledDir: /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/bin
 "/nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/bin/clang++" -cc1 -triple x86_64-apple-macosx11.3.0 -Wundef-prefix=TARGET_OS_ -Werror=undef-prefix -Wdeprecated-objc-isa-usage -Werror=deprecated-objc-isa-usage -emit-obj -dumpdir /nix/store/n5fm8zsf97c1qwqllgxqnlc9nrn4rscd-test-bootstrap-tools/bin/hello3- -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name hello3.cc -mrelocation-model pic -pic-level 2 -mframe-pointer=all -ffp-contract=on -fno-rounding-math -funwind-tables=2 -target-sdk-version=11.3 -fcompatibility-qualified-id-block-type-checking -fvisibility-inlines-hidden-static-local-var -fbuiltin-headers-in-system-modules -fdefine-target-os-macros -target-cpu penryn -tune-cpu generic -debugger-tuning=lldb -fdebug-compilation-dir=/private/tmp/nix-build-test-bootstrap-tools.drv-0 -target-linker-version 954.16 -v -fcoverage-compilation-dir=/private/tmp/nix-build-test-bootstrap-tools.drv-0 -resource-dir /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/lib/clang/21 -idirafter /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include -isystem /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1 -isysroot /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -D TARGET_OS_IPHONE=0 --stdlib=libc++ -internal-isystem /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/bin/../include/c++/v1 -internal-isystem /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/local/include -internal-isystem /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/lib/clang/21/include -internal-externc-isystem /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include -internal-iframework /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -internal-iframework /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/SubFrameworks -internal-iframework /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/Library/Frameworks -fdeprecated-macro -ferror-limit 19 -stack-protector 1 -fblocks -fencode-extended-block-signature -fregister-global-dtors-with-atexit -fgnuc-version=4.2.1 -fskip-odr-check-in-gmf -fcxx-exceptions -fexceptions -fmax-type-align=16 -fcolor-diagnostics -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o /private/tmp/nix-build-test-bootstrap-tools.drv-0/hello3-845cb2.o -x c++ hello3.cc
clang -cc1 version 21.1.1 based upon LLVM 21.1.1 default target x86_64-apple-darwin24.6.0
ignoring nonexistent directory "/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/local/include"
ignoring nonexistent directory "/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/SubFrameworks"
ignoring nonexistent directory "/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/Library/Frameworks"
ignoring duplicate directory "/nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/bin/../include/c++/v1"
ignoring duplicate directory "/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1
 /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/lib/clang/21/include
 /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include
 /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks (framework directory)
End of search list.
 "/nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/bin/ld" -demangle -lto_library /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-llvm-21.1.1-lib/lib/libLTO.dylib -no_deduplicate -dynamic -arch x86_64 -platform_version macos 11.3.0 11.3 -syslibroot /nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mllvm -enable-linkonceodr-outlining -o /nix/store/n5fm8zsf97c1qwqllgxqnlc9nrn4rscd-test-bootstrap-tools/bin/hello3 -L/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/lib -L/nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/lib /private/tmp/nix-build-test-bootstrap-tools.drv-0/hello3-845cb2.o -lc++ -lSystem
Hello World
In file included from hello3.cc:1:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/iostream:45:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/ios:228:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/__locale:17:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/__locale_dir/locale_base_api.h:115:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/__locale_dir/support/apple.h:18:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/__locale_dir/support/bsd_like.h:23:
In file included from /nix/store/pykdcvv5v3rv4h62gnxmqgdhimyv7y9x-bootstrap-tools/include/c++/v1/wchar.h:116:
/nix/store/wf9x4kaaykhnq72v6xvxncp2h2sl97zw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/wchar.h:89:10: fatal error: 'stdarg.h' file not found
   89 | #include <stdarg.h>
      |          ^~~~~~~~~~
1 error generated.
```
