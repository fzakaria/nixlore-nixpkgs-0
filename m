From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Wed, 28 Jan 2026 10:20:08 +0000
Message-ID: <457906.c3810392696@nixpkgs.nixlore.dev>
In-Reply-To: <457906@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#issuecomment-3810392696
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Important lines in the logs of the `x86_64-darwin` and `aarch64-darwin` builds in the nixpkgs-review run:
```
fmt> [ 23%] Built target compile-fp-test
fmt> make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/vhmbzhdinsmfb645mqc2bsvz19z716ha-fmt-9.1.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/14dlvqdlfbk1xk26qabkqiq6hjxlhbf3-fmt-9.1.0
         /nix/store/8p12844k5lfkjly4zq63qac02a5wl8q0-fmt-9.1.0-dev
       Last 25 log lines:
       >       |                ~~~~~~~~~~~^~
       >       |                operator""_a
       > 1 warning generated.
       > [ 20%] Linking CXX static library libtest-main.a
       > [ 20%] Built target test-main
       > [ 22%] Building CXX object test/CMakeFiles/compile-fp-test.dir/__/src/os.cc.o
       > In file included from /nix/build/nix-5808-1263423355/source/test/util.cc:8:
       > In file included from /nix/build/nix-5808-1263423355/source/test/util.h:16:
       > In file included from /nix/build/nix-5808-1263423355/source/include/fmt/os.h:20:
       > /nix/build/nix-5808-1263423355/source/include/fmt/format.h:4168:27: warning: identifier '_a' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
       >  4168 | constexpr auto operator"" _a(const char* s, size_t) -> detail::udl_arg<char> {
       >       |                ~~~~~~~~~~~^~
       >       |                operator""_a
       > In file included from /nix/build/nix-5808-1263423355/source/src/os.cc:13:
       > In file included from /nix/build/nix-5808-1263423355/source/include/fmt/os.h:20:
       > /nix/build/nix-5808-1263423355/source/include/fmt/format.h:4168:27: warning: identifier '_a' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
       >  4168 | constexpr auto operator"" _a(const char* s, size_t) -> detail::udl_arg<char> {
       >       |                ~~~~~~~~~~~^~
       >       |                operator""_a
       > 1 warning generated.
       > 1 warning generated.
       > 1 warning generated.
       > [ 23%] Linking CXX executable ../bin/compile-fp-test
       > [ 23%] Built target compile-fp-test
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/vhmbzhdinsmfb645mqc2bsvz19z716ha-fmt-9.1.0.drv
```
So it seems the `fmt_9` package fails to build.
