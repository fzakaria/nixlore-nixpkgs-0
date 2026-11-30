From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-devedition: 161.0b2 -> 162.0b4
Date: Mon, 30 Nov 2026 22:35:38 +0000
Message-ID: <595795.c7294048738@nixpkgs.nixlore.dev>
In-Reply-To: <595795@nixpkgs.nixlore.dev>
References: <595795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595795#issuecomment-7294048738
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't upgrade to nss 3.134 because even 161.0 isn't compatible.

> Firefox 162 ships on December 8 (in 8 days) 

```
firefox-unwrapped> In file included from /build/firefox-161.0/objdir/security/certverifier/Unified_cpp_certverifier0.cpp:2:
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:577:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
firefox-unwrapped>   577 |       NSSCertDBTrustDomain trustDomain(
firefox-unwrapped>       |                            ^
firefox-unwrapped> /nix/store/cz2gjdvwkmdhqmw2q2f9dqia97girk49-nss-3.134-dev/include/nss/mozpkix/pkixtypes.h:358:18: note: unimplemented pure virtual method 'CheckMLDSAParameterSetIsAcceptable' in 'NSSCertDBTrustDomain'
firefox-unwrapped>   358 |   virtual Result CheckMLDSAParameterSetIsAcceptable(
firefox-unwrapped>       |                  ^
firefox-unwrapped> /nix/store/cz2gjdvwkmdhqmw2q2f9dqia97girk49-nss-3.134-dev/include/nss/mozpkix/pkixtypes.h:368:18: note: unimplemented pure virtual method 'VerifyMLDSASignedData' in 'NSSCertDBTrustDomain'
firefox-unwrapped>   368 |   virtual Result VerifyMLDSASignedData(Input data,
firefox-unwrapped>       |                  ^
firefox-unwrapped> In file included from /build/firefox-161.0/objdir/security/certverifier/Unified_cpp_certverifier0.cpp:2:
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:611:30: error: variable type 'NSSCertDBTrustDomain' is an abstract class
firefox-unwrapped>   611 |         NSSCertDBTrustDomain trustDomain(
firefox-unwrapped>       |                              ^
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:673:30: error: variable type 'NSSCertDBTrustDomain' is an abstract class
firefox-unwrapped>   673 |         NSSCertDBTrustDomain trustDomain(
firefox-unwrapped>       |                              ^
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:741:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
firefox-unwrapped>   741 |       NSSCertDBTrustDomain trustDomain(
firefox-unwrapped>       |                            ^
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:759:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
firefox-unwrapped>   759 |       NSSCertDBTrustDomain trustDomain(
firefox-unwrapped>       |                            ^
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:787:28: error: variable type 'NSSCertDBTrustDomain' is an abstract class
firefox-unwrapped>   787 |       NSSCertDBTrustDomain trustDomain(
firefox-unwrapped>       |                            ^
firefox-unwrapped> /build/firefox-161.0/security/certverifier/CertVerifier.cpp:832:32: error: variable type 'mozilla::psm::AppTrustDomain' is an abstract class
firefox-unwrapped>   832 |   mozilla::psm::AppTrustDomain trustDomain(std::move(emptyCertList));
firefox-unwrapped>       |                                ^
firefox-unwrapped> In file included from /build/firefox-161.0/objdir/security/ct/Unified_cpp_security_ct0.cpp:20:
firefox-unwrapped> /build/firefox-161.0/security/ct/CTLogVerifier.cpp:28:7: warning: abstract class is marked 'final' [-Wabstract-final-class]
firefox-unwrapped>    28 | class SignatureParamsTrustDomain final : public TrustDomain {
firefox-unwrapped>       |       ^
firefox-unwrapped> /nix/store/cz2gjdvwkmdhqmw2q2f9dqia97girk49-nss-3.134-dev/include/nss/mozpkix/pkixtypes.h:358:18: note: unimplemented pure virtual method 'CheckMLDSAParameterSetIsAcceptable' in 'SignatureParamsTrustDomain'
firefox-unwrapped>   358 |   virtual Result CheckMLDSAParameterSetIsAcceptable(
firefox-unwrapped>       |                  ^
firefox-unwrapped> /nix/store/cz2gjdvwkmdhqmw2q2f9dqia97girk49-nss-3.134-dev/include/nss/mozpkix/pkixtypes.h:368:18: note: unimplemented pure virtual method 'VerifyMLDSASignedData' in 'SignatureParamsTrustDomain'
firefox-unwrapped>   368 |   virtual Result VerifyMLDSASignedData(Input data,
firefox-unwrapped>       |                  ^
firefox-unwrapped> In file included from /build/firefox-161.0/objdir/security/ct/Unified_cpp_security_ct0.cpp:20:
firefox-unwrapped> /build/firefox-161.0/security/ct/CTLogVerifier.cpp:118:30: error: variable type 'SignatureParamsTrustDomain' is an abstract class
firefox-unwrapped>   118 |   SignatureParamsTrustDomain trustDomain;
firefox-unwrapped>       |                              ^
[...]
firefox-unwrapped> In file included from /build/firefox-161.0/netwerk/protocol/http/nsHttpConnection.cpp:21:
firefox-unwrapped> /nix/store/cz2gjdvwkmdhqmw2q2f9dqia97girk49-nss-3.134-dev/include/nss/mozpkix/pkixnss.h:56:45: error: unknown type name 'MLDSAParameterSet'
firefox-unwrapped>    56 | Result VerifyMLDSASignedDataNSS(Input data, MLDSAParameterSet parameterSet,
firefox-unwrapped>       |                                             ^
[...]
firefox-unwrapped> make[2]: *** [/build/firefox-161.0/config/recurse.mk:79: netwerk/protocol/http/target-objects] Error 2
```
