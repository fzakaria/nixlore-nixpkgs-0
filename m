From: "kekeqwq" <kekeqwq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: 1.2.0 -> 1.4.2
Date: Fri, 06 Feb 2026 03:33:30 +0000
Message-ID: <477365.c3857769743@nixpkgs.nixlore.dev>
In-Reply-To: <477365@nixpkgs.nixlore.dev>
References: <477365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477365#issuecomment-3857769743
X-GitHub-Login: kekeqwq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not work in darwin
```code
  CC       ../lib/curlx/libcurltool_la-version_win32.lo
  CC       ../lib/curlx/libcurltool_la-wait.lo
  CC       ../lib/curlx/libcurltool_la-warnless.lo
  CC       tool_hugehelp.o
  CC       tool_ca_embed.o
  CCLD     curlinfo
  CCLD     libcurltool.la
  CCLD     curl-impersonate
make[2]: Leaving directory '/nix/var/nix/builds/nix-14286-3889355657/source/curl-8_15_0/src'
Making all in scripts
make[2]: Entering directory '/nix/var/nix/builds/nix-14286-3889355657/source/curl-8_15_0/scripts'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/nix/var/nix/builds/nix-14286-3889355657/source/curl-8_15_0/scripts'
make[2]: Entering directory '/nix/var/nix/builds/nix-14286-3889355657/source/curl-8_15_0'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/nix/var/nix/builds/nix-14286-3889355657/source/curl-8_15_0'
make[1]: Leaving directory '/nix/var/nix/builds/nix-14286-3889355657/source/curl-8_15_0'
buildPhase completed in 5 minutes 9 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash VERBOSE=y checkbuild
Build OK
cd curl-8_15_0
# Make sure all needed features were compiled in
./src/curl-impersonate -V | grep -q zlib
./src/curl-impersonate -V | grep -q zstd
./src/curl-impersonate -V | grep -q brotli
./src/curl-impersonate -V | grep -q nghttp2
./src/curl-impersonate -V | grep -q BoringSSL
case "darwin25.2.0" in \
  darwin*|ios*|tvos*|watchos*) ./src/curl-impersonate -V | grep -q AppleIDN ;; \
  *android*) ;; \
  *) ./src/curl-impersonate -V | grep -q libidn2 ;; \
esac

make: *** [Makefile:106: checkbuild] Error 1

```
