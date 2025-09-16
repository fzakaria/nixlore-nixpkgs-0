From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onnxruntime: 1.22.0 -> 1.22.2
Date: Tue, 16 Sep 2025 01:46:47 +0000
Message-ID: <437307.c3294547635@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307#issuecomment-3294547635
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox-beta failure excerpt:

```log
In file included from Unified_cpp_certverifier0.cpp:2:
In file included from /build/firefox-143.0/security/certverifier/CertVerifier.cpp:11:
/build/firefox-143.0/security/manager/ssl/AppTrustDomain.h:37:18: error: 'CheckRevocation' marked 'override' but does not override any member functions
   37 |   virtual Result CheckRevocation(
      |                  ^
/build/firefox-143.0/security/manager/ssl/AppTrustDomain.h:21:7: warning: abstract class is marked 'final' [-Wabstract-final-class]
   21 | class AppTrustDomain final : public mozilla::pkix::TrustDomain {
      |       ^
/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss/mozpkix/pkixtypes.h:271:18: note: unimplemented pure virtual method 'CheckRevocation' in 'AppTrustDomain'
  271 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^
In file included from Unified_cpp_certverifier0.cpp:2:
In file included from /build/firefox-143.0/security/certverifier/CertVerifier.cpp:11:
/build/firefox-143.0/security/manager/ssl/AppTrustDomain.h:37:18: warning: 'mozilla::psm::AppTrustDomain::CheckRevocation' hides overloaded virtual function [-Woverloaded-virtual]
   37 |   virtual Result CheckRevocation(
      |                  ^
/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss/mozpkix/pkixtypes.h:271:18: note: hidden overloaded virtual function 'mozilla::pkix::TrustDomain::CheckRevocation' declared here: different number of parameters (6 vs 7)
  271 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^
In file included from Unified_cpp_certverifier0.cpp:2:
In file included from /build/firefox-143.0/security/certverifier/CertVerifier.cpp:16:
/build/firefox-143.0/security/certverifier/NSSCertDBTrustDomain.h:190:18: error: 'CheckRevocation' marked 'override' but does not override any member functions
  190 |   virtual Result CheckRevocation(
      |                  ^
/build/firefox-143.0/security/certverifier/NSSCertDBTrustDomain.h:190:18: warning: 'mozilla::psm::NSSCertDBTrustDomain::CheckRevocation' hides overloaded virtual function [-Woverloaded-virtual]
/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss/mozpkix/pkixtypes.h:271:18: note: hidden overloaded virtual function 'mozilla::pkix::TrustDomain::CheckRevocation' declared here: different number of parameters (6 vs 7)
  271 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o Unified_cpp_sandbox_linux1.o -c  -I/build/firefox-143.0/objdir/dist/system_wrappers -include /build/firefox-143.0/config/gcc_hidden.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG=1 -DTRIMMED=1 -DNS_NO_XPCOM -I/build/firefox-143.0/security/sandbox/linux -I/build/firefox-143.0/objdir/security/sandbox/linux -I/build/firefox-143.0/security/sandbox/linux -I/build/firefox-143.0/security/sandbox/chromium-shim -I/build/firefox-143.0/security/sandbox/chromium -I/build/firefox-143.0/security/sandbox/chromium-shim/base/allocator/partition_allocator/src -I/build/firefox-143.0/security/sandbox/chromium/base/allocator/partition_allocator/src -I/build/firefox-143.0/third_party/abseil-cpp -I/build/firefox-143.0/nsprpub -I/build/firefox-143.0/mozglue/baseprofiler/core -I/build/firefox-143.0/objdir/dist/include -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/nix/store/0jw4pq85g9gp42rqnav6ldf6xa6q0y2p-libpng-apng-1.6.49-dev/include/libpng16 -I/nix/store/29mcvdnd9s6sp46cjmqm0pfg4xs56rik-zlib-1.3.1-dev/include -I/nix/store/ssshfj3zgwnx3j77spypa7c5v5ixc5sc-pixman-0.46.2/include/pixman-1 -I/nix/store/9wh2a0p15cls6gs3rwcwv4f0rp2b3n0p-icu4c-77.1-dev/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -Wno-error=stack-protector -fno-strict-aliasing -ffp-contract=off -DNS_FREE_PERMANENT_DATA=1 -fprofile-generate -MD -MP -MF .deps/Unified_cpp_sandbox_linux1.o.pp   Unified_cpp_sandbox_linux1.cpp
In file included from Unified_cpp_security_ct0.cpp:20:
/build/firefox-143.0/security/ct/CTLogVerifier.cpp:46:46: error: non-virtual member function marked 'override' hides virtual member function
   46 |                                const Input*) override {
      |                                              ^
/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss/mozpkix/pkixtypes.h:271:18: note: hidden overloaded virtual function 'mozilla::pkix::TrustDomain::CheckRevocation' declared here: different number of parameters (6 vs 7)
  271 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^
In file included from Unified_cpp_security_ct0.cpp:20:
/build/firefox-143.0/security/ct/CTLogVerifier.cpp:30:7: warning: abstract class is marked 'final' [-Wabstract-final-class]
   30 | class SignatureParamsTrustDomain final : public TrustDomain {
      |       ^
/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss/mozpkix/pkixtypes.h:271:18: note: unimplemented pure virtual method 'CheckRevocation' in 'SignatureParamsTrustDomain'
  271 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^
In file included from Unified_cpp_security_ct0.cpp:20:
/build/firefox-143.0/security/ct/CTLogVerifier.cpp:121:30: error: variable type 'SignatureParamsTrustDomain' is an abstract class
  121 |   SignatureParamsTrustDomain trustDomain;
      |                              ^
In file included from Unified_cpp_certverifier0.cpp:2:
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:567:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
  567 |       NSSCertDBTrustDomain trustDomain(
      |                            ^
/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss/mozpkix/pkixtypes.h:271:18: note: unimplemented pure virtual method 'CheckRevocation' in 'NSSCertDBTrustDomain'
  271 |   virtual Result CheckRevocation(EndEntityOrCA endEntityOrCA,
      |                  ^
In file included from Unified_cpp_certverifier0.cpp:2:
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:600:30: error: variable type 'NSSCertDBTrustDomain' is an abstract class
  600 |         NSSCertDBTrustDomain trustDomain(
      |                              ^
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:662:30: error: variable type 'NSSCertDBTrustDomain' is an abstract class
  662 |         NSSCertDBTrustDomain trustDomain(
      |                              ^
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:724:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
  724 |       NSSCertDBTrustDomain trustDomain(
      |                            ^
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:742:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
  742 |       NSSCertDBTrustDomain trustDomain(
      |                            ^
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:770:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
  770 |       NSSCertDBTrustDomain trustDomain(
      |                            ^
/build/firefox-143.0/security/certverifier/CertVerifier.cpp:815:32: error: variable type 'mozilla::psm::AppTrustDomain' is an abstract class
  815 |   mozilla::psm::AppTrustDomain trustDomain(std::move(emptyCertList));
      |                                ^
```
