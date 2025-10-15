From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphone: Can't verify certificate.
Date: Wed, 15 Oct 2025 18:16:30 +0000
Message-ID: <452331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452331
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When connecting to a SIP account TLS certificate's can't be verified.

### Steps to reproduce

1. Start Linphone.
2. Add a SIP account (Mine is hosted at `toronto8.voip.ms`)
3. Notice that there is a triangle warning indicator on the account status.

### Expected behaviour

TLS verification works.

### Screenshots

_No response_

### Relevant log output
```console
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE channel [0x55df17eacf10]: starting resolution of toronto8.voip.ms
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE channel[0x55df17eacf10]: entering state RES_IN_PROGRESS
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE transaction [0x55df1a03a0f0] channel state changed to [RES_IN_PROGRESS]
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE Resolver is using DNS server(s):
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE 	127.0.0.53
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE resolver_process_data dns_res_check() in progress
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE DNS resolution awaiting response, queued to main loop
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE Resolver is using DNS server(s):
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE 	127.0.0.53
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE resolver_process_data dns_res_check() in progress
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE DNS resolution awaiting response, queued to main loop
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE Resolver is using DNS server(s):
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE 	127.0.0.53
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE resolver_process_data dns_res_check() in progress
2025-10-15 14:07:00:397 [linphone/belle-sip] MESSAGE DNS resolution awaiting response, queued to main loop
2025-10-15 14:07:00:417 [linphone/belle-sip] MESSAGE resolver_process_data dns_res_check() in progress
2025-10-15 14:07:00:417 [linphone/belle-sip] MESSAGE toronto8.voip.ms resolved to 208.100.60.57
2025-10-15 14:07:00:417 [linphone/belle-sip] MESSAGE resolver[0x55df1aee0860]: starting aaaa timeout since A response is received.
2025-10-15 14:07:00:417 [linphone/belle-sip] MESSAGE resolver_process_data dns_res_check() in progress
2025-10-15 14:07:00:417 [linphone/belle-sip] MESSAGE Channel [0x55df17e77b50]: Connected at TCP level, now doing TLS handshake with cname=download.linphone.org
2025-10-15 14:07:00:417 [linphone/bctbx] MESSAGE bctbx_ssl_handshake(): state='TLS_ST_CW_CLNT_HELLO', err=''
2025-10-15 14:07:00:417 [linphone/belle-sip] MESSAGE Channel [0x55df17e77b50]: SSL handshake in progress...
2025-10-15 14:07:00:437 [linphone/belle-sip] MESSAGE resolver[0x55df1a0d0dc0]: starting SRV timer since A/AAAA fallback response is received.
2025-10-15 14:07:00:437 [linphone/belle-sip] MESSAGE channel[0x55df17eacf10]: entering state RES_DONE
2025-10-15 14:07:00:437 [linphone/belle-sip] MESSAGE transaction [0x55df1a03a0f0] channel state changed to [RES_DONE]
2025-10-15 14:07:00:437 [linphone/belle-sip] MESSAGE channel[0x55df17eacf10]: entering state CONNECTING
2025-10-15 14:07:00:437 [linphone/belle-sip] MESSAGE transaction [0x55df1a03a0f0] channel state changed to [CONNECTING]
2025-10-15 14:07:00:437 [linphone/belle-sip] MESSAGE Trying to connect to [TLS://::ffff:208.100.60.57:5061]
2025-10-15 14:07:00:437 [linphone/liblinphone] MESSAGE fill_auth_info(): no auth info found
2025-10-15 14:07:00:457 [linphone/belle-sip] MESSAGE Channel [0x55df17eacf10]: Connected at TCP level, now doing TLS handshake with cname=toronto8.voip.ms
2025-10-15 14:07:00:457 [linphone/bctbx] MESSAGE bctbx_ssl_handshake(): state='TLS_ST_CW_CLNT_HELLO', err=''
2025-10-15 14:07:00:457 [linphone/belle-sip] MESSAGE Channel [0x55df17eacf10]: SSL handshake in progress...
2025-10-15 14:07:00:477 [linphone/bctbx] MESSAGE bctbx_ssl_handshake(): state='TLS_ST_CR_CERT', err='error:0A000086:SSL routines::certificate verify failed'
2025-10-15 14:07:00:477 [linphone/belle-sip] ERROR Channel [0x55df17eacf10]: SSL handshake failed : bctoolbox defined error code [-0x70030000]
2025-10-15 14:07:00:477 [linphone/belle-sip] ERROR Cannot connect to [TLS://toronto8.voip.ms:5061]
2025-10-15 14:07:00:477 [linphone/belle-sip] MESSAGE channel[0x55df17eacf10]: entering state ERROR
2025-10-15 14:07:00:497 [linphone/belle-sip] MESSAGE transaction [0x55df1a03a0f0] channel state changed to [ERROR]
```
### Additional context

There also seems to be similar errors for other TLS verification in the logs:
```
2025-10-15 14:04:15:695 [linphone/belle-sip] ERROR Cannot connect to [TLS://download.linphone.org:443]
```
I have verified that the remote certificate is correct by using the `openssl` command line.
```
% openssl s_client toronto8.voip.ms:5061 <<<''
Connecting to 208.100.60.57
CONNECTED(00000003)
depth=2 C=US, O=Internet Security Research Group, CN=ISRG Root X1
verify return:1
depth=1 C=US, O=Let's Encrypt, CN=R13
verify return:1
depth=0 CN=montreal1.voip.ms
verify return:1
---
Certificate chain
 0 s:CN=montreal1.voip.ms
   i:C=US, O=Let's Encrypt, CN=R13
   a:PKEY: RSA, 2048 (bit); sigalg: sha256WithRSAEncryption
   v:NotBefore: Sep  5 07:02:22 2025 GMT; NotAfter: Dec  4 07:02:21 2025 GMT
 1 s:C=US, O=Let's Encrypt, CN=R13
   i:C=US, O=Internet Security Research Group, CN=ISRG Root X1
   a:PKEY: RSA, 2048 (bit); sigalg: sha256WithRSAEncryption
   v:NotBefore: Mar 13 00:00:00 2024 GMT; NotAfter: Mar 12 23:59:59 2027 GMT
---
Server certificate
-----BEGIN CERTIFICATE-----
MIIGojCCBYqgAwIBAgISBl0X1Rlmt/V0WKDmUxPj8aWJMA0GCSqGSIb3DQEBCwUA
MDMxCzAJBgNVBAYTAlVTMRYwFAYDVQQKEw1MZXQncyBFbmNyeXB0MQwwCgYDVQQD
EwNSMTMwHhcNMjUwOTA1MDcwMjIyWhcNMjUxMjA0MDcwMjIxWjAcMRowGAYDVQQD
ExFtb250cmVhbDEudm9pcC5tczCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoC
ggEBANyZYU6BAZdOd1Vh1c1HJY0Cjfc4G1ZatLM5dvx9VX3u3NJg5GwINRYCzvFv
5zoJ8VOhb3bOa569y0SVo9KUBacJAsJrDQeVGezYGDQMHiTzlSsSjYCVaeK5D0tG
ov1lSgVYx3pGU0zsMrnNpBFw/ihsfSn9sRm9r9mcZi/D35sJ/yST1PbN4BhjBJgK
sU261Z/W6OSOXtDxpc95g/gIv5NbLPmf4Tsi2WGMoumS4gctQfsaxgZ2YzxUfFe4
tjXiTN6iQ/EFiY8KCookkZz/nrbov4Jr5Y0a7UImdUyTK4ufu1ZU0hnvDS6doasZ
sSbooa06N4aPF6VErhQ3R+fNEC8CAwEAAaOCA8UwggPBMA4GA1UdDwEB/wQEAwIF
oDAdBgNVHSUEFjAUBggrBgEFBQcDAQYIKwYBBQUHAwIwDAYDVR0TAQH/BAIwADAd
BgNVHQ4EFgQUTy96nWlc9rcFyhPTLhhsJMP4bPYwHwYDVR0jBBgwFoAU56ufDywz
oFPTXk94yLKEDjvWkjMwMwYIKwYBBQUHAQEEJzAlMCMGCCsGAQUFBzAChhdodHRw
Oi8vcjEzLmkubGVuY3Iub3JnLzCCAb0GA1UdEQSCAbQwggGwghFtb250cmVhbDEu
dm9pcC5tc4ISbW9udHJlYWwxMC52b2lwLm1zghFtb250cmVhbDIudm9pcC5tc4IR
bW9udHJlYWwzLnZvaXAubXOCEW1vbnRyZWFsNC52b2lwLm1zghFtb250cmVhbDUu
dm9pcC5tc4IRbW9udHJlYWw2LnZvaXAubXOCEW1vbnRyZWFsNy52b2lwLm1zghFt
b250cmVhbDgudm9pcC5tc4IRbW9udHJlYWw5LnZvaXAubXOCEHRvcm9udG8xLnZv
aXAubXOCEXRvcm9udG8xMC52b2lwLm1zghB0b3JvbnRvMi52b2lwLm1zghB0b3Jv
bnRvMy52b2lwLm1zghB0b3JvbnRvNC52b2lwLm1zghB0b3JvbnRvNS52b2lwLm1z
ghB0b3JvbnRvNi52b2lwLm1zghB0b3JvbnRvNy52b2lwLm1zghB0b3JvbnRvOC52
b2lwLm1zghB0b3JvbnRvOS52b2lwLm1zghJ2YW5jb3V2ZXIxLnZvaXAubXOCEnZh
bmNvdXZlcjIudm9pcC5tc4ISdmFuY291dmVyMy52b2lwLm1zMBMGA1UdIAQMMAow
CAYGZ4EMAQIBMC4GA1UdHwQnMCUwI6AhoB+GHWh0dHA6Ly9yMTMuYy5sZW5jci5v
cmcvMTAuY3JsMIIBBQYKKwYBBAHWeQIEAgSB9gSB8wDxAHcADeHyMCvTDcFAYhIJ
6lUu/Ed0fLHX6TDvDkIetH5OqjQAAAGZGOSA9QAABAMASDBGAiEAzbmeAU8oZpsZ
emT4su1R5SnCRGlmUhI2QoIaCUN99k0CIQD//wtXTeWd+nzwXEjbOdE4f/q2wDBo
KJy3Q4J+mcOHxAB2ABoE/0nQVB1Ar/agw7/x2MRnL07s7iNAaJhrF0Au3Il9AAAB
mRjkgRQAAAQDAEcwRQIhAMCPD3X/Rp1sLV2DTHNp6PZdbeyE63fWJ+ggSxVe5f1u
AiBpKio750259EnvnY0ysmvVhow0P95x6GEaZVWQtF4rNTANBgkqhkiG9w0BAQsF
AAOCAQEAKw6MHXIeulkdKNlrNxM8vaIPLD57LK2JNKrtkoa8de6SLuJd5S/EyF/T
GwpP5uhCzRTEdQCLBrnctVzL2b4BDaT4dsFdd/2fA/wOmBzjoiAhUQuLB9arBDMh
dFpx/Zx1NBUYf+UkbdXQSMtiobH5U/n5ykHj5Br4ddB7hh793aplYEHwFJM2qSX4
Ej0eBsbidwC889tMf9nO0QzPIDVav4mGxr46jy+6RC5KRvObnttLXEN40gmmx03d
kENvJmL6/p/Tm7eleLbZ4Marms8g87hXEhsqHRIO8csbvcP4JpJVrFXgw+O6Rasn
g/1KbYuhp3MAmLfVwQRoSeGvtNc7ZQ==
-----END CERTIFICATE-----
subject=CN=montreal1.voip.ms
issuer=C=US, O=Let's Encrypt, CN=R13
---
No client certificate CA names sent
---
SSL handshake has read 3318 bytes and written 1867 bytes
Verification: OK
---
New, TLSv1.2, Cipher is AES256-GCM-SHA384
Protocol: TLSv1.2
Server public key is 2048 bit
Secure Renegotiation IS supported
Compression: NONE
Expansion: NONE
No ALPN negotiated
SSL-Session:
    Protocol  : TLSv1.2
    Cipher    : AES256-GCM-SHA384
    Session-ID: 0C58F1BAD99546C5CB84C0345FF0C502A48BBC6B19645B9B14C625EFB0DDD8CC
    Session-ID-ctx: 
    Master-Key: EBB72AC4D44001FB4571CD34EA57895CA6BE0909266E72AB754C64311E9760611D4B9C075BE4C0FCA609A87E0FBB345B
    PSK identity: None
    PSK identity hint: None
    SRP username: None
    TLS session ticket lifetime hint: 300 (seconds)
    TLS session ticket:
    0000 - 82 97 81 23 e8 68 ec 04-9b 3d 73 1f e1 1c 21 43   ...#.h...=s...!C
    0010 - 47 e7 7e ea 05 df 32 82-83 82 a6 0b 2b 36 82 cd   G.~...2.....+6..
    0020 - af e1 3d 01 5c b7 94 57-33 e9 a4 e2 3f 13 14 23   ..=.\..W3...?..#
    0030 - a4 b7 a2 bc 5f fa 48 8f-16 12 e2 36 77 65 01 8b   ...._.H....6we..
    0040 - ae c5 61 c1 39 33 7e b6-a9 ef 9a 90 ad a6 fb 73   ..a.93~........s
    0050 - c7 6b 0e 68 84 69 f7 ba-45 62 2f 39 10 0c 2d 27   .k.h.i..Eb/9..-'
    0060 - 3f 86 45 2b d7 eb de 66-a9 e9 13 fb a8 15 41 41   ?.E+...f......AA
    0070 - ee 33 c4 03 6b 9d 4e 06-3d c0 68 36 20 aa c0 2c   .3..k.N.=.h6 ..,
    0080 - 88 c4 6b 12 57 ae 8e a4-a2 2b 4e 73 86 14 b4 35   ..k.W....+Ns...5
    0090 - 5d 50 b8 67 92 b3 4b a1-c2 4c a0 f4 d1 bb 8d b2   ]P.g..K..L......
    00a0 - 8d 7b 1d 0f 89 d2 b2 cf-b2 14 f9 65 60 fb 8f 7e   .{.........e`..~

    Start Time: 1760551700
    Timeout   : 7200 (sec)
    Verify return code: 0 (ok)
    Extended master secret: no
---
DONE
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.52, NixOS, 25.11 (Xantusia), 25.11pre876718.cf3f5c4def3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5sihgwkxhhww31c29cz0j0nfk7mv9ryp-nixos/nixos`

### Notify maintainers

cc @Naxdy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452331
