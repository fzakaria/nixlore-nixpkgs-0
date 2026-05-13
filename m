From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] curlMinimal: 8.19.0 -> 8.20.0
Date: Wed, 13 May 2026 22:01:37 +0000
Message-ID: <517417.c4445541139@nixpkgs.nixlore.dev>
In-Reply-To: <517417@nixpkgs.nixlore.dev>
References: <517417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517417#issuecomment-4445541139
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests build fine except for an unrelated failure in ocaml5.3.0-ca-certs-1.0.1

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6n7ic624nxrz7kfdq0f5l2h739nqn46b-ca-certs-1.0.1.tbz
source root is ca-certs-1.0.1
setting SOURCE_DATE_EPOCH to timestamp 1744736851 of file "ca-certs-1.0.1/test/tests.ml"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[1;35mWarning[0m: Cache directories could not be created: Permission denied; disabling
cache
[3mHint:[0m Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Done: 100% (2/2, 0 left) (jobs: 0)
                                  
Done: 55% (19/34, 15 left) (jobs: 0)
                                    
Done: 52% (19/36, 17 left) (jobs: 0)
                                    
Done: 53% (22/41, 19 left) (jobs: 2)
                                    
Done: 60% (25/41, 16 left) (jobs: 3)
                                    
Done: 65% (27/41, 14 left) (jobs: 3)
                                    
Done: 78% (32/41, 9 left) (jobs: 2)
                                   
Done: 85% (35/41, 6 left) (jobs: 1)
                                   
Done: 92% (38/41, 3 left) (jobs: 1)
                                   
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
[1;35mWarning[0m: Cache directories could not be created: Permission denied; disabling
cache
[3mHint:[0m Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Done: 100% (4/4, 0 left) (jobs: 0)
                                  
Done: 53% (8/15, 7 left) (jobs: 0)
                                  
Done: 84% (16/19, 3 left) (jobs: 1)
                                   
Done: 89% (17/19, 2 left) (jobs: 1)
                                   
Done: 94% (18/19, 1 left) (jobs: 1)
                                   
Done: 95% (19/20, 1 left) (jobs: 1)
                                   
[0;1mFile "test/dune", line 2, characters 7-12:[0m
2 |  (name tests)
           ^^^^^
[2m(cd _build/default/test && ./tests.exe)[0m
Testing `[1mverification tests[0m'.
[2mThis run has ID `4CC5UW3S'.[0m

  [32m[OK][0m          [36mX509 certificate validation[0m          0   google.com.
[1;31m>[0m [31m[FAIL][0m        [36mX509 certificate validation[0m          1   extended-validation....
  [32m[OK][0m          [36mX509 certificate validation[0m          2   self-signed.badssl.com.
  [32m[OK][0m          [36mX509 certificate validation[0m          3   expired.badssl.com.
  [32m[OK][0m          [36mX509 certificate validation[0m          4   untrusted-root.badss...
  [32m[OK][0m          [36mX509 certificate validation[0m          5   wrong.host.badssl.com.
  [32m[OK][0m          [36mX509 certificate validation[0m          6   incomplete-chain.bad...
  [32m[OK][0m          [36mX509 certificate validation[0m          7   sha1-intermediate.ba...
  [32m[OK][0m          [36mX509 certificate validation[0m          8   wrong.host.google.com.

[2m┌──────────────────────────────────────────────────────────────────────────────┐[0m
[2m│ [0m[31m[FAIL][0m        [36mX509 certificate validation[0m          1   extended-validati...[2m  │[0m
[2m└──────────────────────────────────────────────────────────────────────────────┘[0m
[33mASSERT[0m test one extended-validation.badssl.com
[31mFAIL[0m test one extended-validation.badssl.com

   Expected: `[32mOk X.509 certificate[0m
[32mversion 3[0m
[32mserial 0edb 312f ab38 9869  1589 89de b1b7 3fd7  [0m
[32malgorithm RSA-PKCS1-SHA256[0m
[32missuer /C=US/O=DigiCert Inc/OU=www.digicert.com/CN=DigiCert SHA2 Extended Validation Server CA[0m
[32mvalid from 2020-06-23 00:00:00 +00:00 until 2022-08-10 12:00:00 +00:00[0m
[32msubject /2.5.4.15=#50726976617465204f7267616e697a6174696f6e/1.3.6.1.4.1.311.60.2.1.3=#5553/1.3.6.1.4.1.311.60.2.1.2=#43616c69666f726e6961/Serialnumber=C2543436/C=US/ST=California/L=Mountain View/O=Mozilla Foundation/CN=extended-validation.badssl.com[0m
[32mextensions unsupported 1.3.6.1.4.1.11129.2.4.2: 0482 016b 0169 0076  0029 79be f09e 3939  21f0 5673 9f63 a577  e5be 577d 9c60 0af8  f94d 5d26 5c25 5dc7  8400 0001 72e1 c1ef  2e00 0004 0300 4730  4502 2100 b9fd be70  9866 cc3a 4807 fc6b  a944 f157 676f 4268  61bc 2503 0592 3ce0  073f 27a3 0220 650c  2384 7eab 1fc9 5b51  7f72 dfe0 cb3f 2509  300e 895f 2fb5 f242  90f7 4273 6a72 0077  0022 4545 0759 5524  5696 3fa1 2ff1 f76d  86e0 2326 63ad c04b  7f5d c683 5c6e e20f  0200 0001 72e1 c1ef  3800 0004 0300 4830  4602 2100 88ee 38ab  587a 1e1b 9556 d050  ccec c901 da99 14ca  2d91 cccf 490c 5679  1d77 c627 0221 00c5  9214 928c e7bc 7e6c  555f 3899 2acf 7574  bc32 3f9f 2c24 23de  83a4 713b b480 dd00  7600 41c8 cab1 df22  464a 10c6 a13a 0942  875e 4e31 8b1b 03eb  eb4b c768 f090 6296  06f6 0000 0172 e1c1  eefa 0000 0403 0047  3045 0220 127b f665  358d a7aa 670b 5fa8  678d 7bbb 7b14 8447  f066 8405 4a1d ec40  786c 1476 0221 009b  a79b 64b8 1f2c ffa1  fbb3 e02b 3df0 f927  ced3 e545 8de0 4b13  be6b 2f25 afb5 e4[0m
[32munsupported 1.3.6.1.5.5.7.1.1: 307a 3024 0608 2b06  0105 0507 3001 8618  6874 7470 3a2f 2f6f  6373 702e 6469 6769  6365 7274 2e63 6f6d  3052 0608 2b06 0105  0507 3002 8646 6874  7470 3a2f 2f63 6163  6572 7473 2e64 6967  6963 6572 742e 636f  6d2f 4469 6769 4365  7274 5348 4132 4578  7465 6e64 6564 5661  6c69 6461 7469 6f6e  5365 7276 6572 4341  2e63 7274 [0m
[32msubjectKeyIdentifier 9dee c17b 810b 3a47  6971 187d 1137 93bc  a51b 3ffb [0m
[32mcritical keyUsage key encipherment, digital signature[0m
[32msubjectAlternativeName dns extended-validation.badssl.com [0m
[32mcritical basicConstraints CA false depth none[0m
[32mcRLDistributionPoints name full uri http://crl3.digicert.com/sha2-ev-server-g2.crl[0m
[32m reason none issuer none; name full uri http://crl4.digicert.com/sha2-ev-server-g2.crl[0m
[32m reason none issuer none[0m
[32mpolicies some oid 2.16.840.1.114412.2.1; some oid 2.23.140.1.1[0m
[32mauthorityKeyIdentifier identifier 3dd3 50a5 d6a0 adee  f34a 600a 65d3 21d4  f8f8 d60f [0m
[32missuer  serial none [0m
[32mextendedKeyUsage server authentication, client authentication[0m
[32m, X.509 certificate[0m
[32mversion 3[0m
[32mserial 0c79 a944 b08c 1195  2092 615f e26b 1d83  [0m
[32malgorithm RSA-PKCS1-SHA256[0m
[32missuer /C=US/O=DigiCert Inc/OU=www.digicert.com/CN=DigiCert High Assurance EV Root CA[0m
[32mvalid from 2013-10-22 12:00:00 +00:00 until 2028-10-22 12:00:00 +00:00[0m
[32msubject /C=US/O=DigiCert Inc/OU=www.digicert.com/CN=DigiCert SHA2 Extended Validation Server CA[0m
[32mextensions unsupported 1.3.6.1.5.5.7.1.1: 3026 3024 0608 2b06  0105 0507 3001 8618  6874 7470 3a2f 2f6f  6373 702e 6469 6769  6365 7274 2e63 6f6d  [0m
[32msubjectKeyIdentifier 3dd3 50a5 d6a0 adee  f34a 600a 65d3 21d4  f8f8 d60f [0m
[32mcritical keyUsage digital signature, CRL sign, key cert sign[0m
[32mcritical basicConstraints CA true depth 0[0m
[32mcRLDistributionPoints name full uri http://crl4.digicert.com/DigiCertHighAssuranceEVRootCA.crl[0m
[32m reason none issuer none policies any[0m
[32mauthorityKeyIdentifier identifier b13e c369 03f8 bf47  01d4 9826 1a08 02ef  6364 2bc3 [0m
[32missuer  serial none [0m
[32mextendedKeyUsage server authentication, client authentication [0m'
   Received: `[31mError invalid certificate chain[0m'

Raised at Alcotest_engine__Test.check in file "src/alcotest-engine/test.ml", lines 216-226, characters 4-19
Called from Alcotest_engine__Core.Make.protect_test.(fun) in file "src/alcotest-engine/core.ml", line 186, characters 17-23
Called from Alcotest_engine__Monad.Identity.catch in file "src/alcotest-engine/monad.ml", line 24, characters 31-35

Logs saved to `[36m~/ca-certs-1.0.1/_build/default/test/_build/_tests/verification tests/X509 certificate validation.001.output[0m'.
 [2m──────────────────────────────────────────────────────────────────────────────[0m

Full test results in `[36m~/ca-certs-1.0.1/_build/default/test/_build/_tests/verification tests[0m'.
[31m1 failure![0m in 0.002s. 9 tests run.
tests.exe: [DEBUG] using /nix/store/flx2mpnsvhqswf44pncjdcc4xyp7yd67-nss-cacert-3.123/etc/ssl/certs/ca-bundle.crt (from SSL_CERT_FILE)
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
tests.exe: [WARNING] Ignoring undecodable trust anchor: ignore non certificate (TRUSTED CERTIFICATE).
Done: 95% (19/20, 1 left) (jobs: 1)
                                   

```
