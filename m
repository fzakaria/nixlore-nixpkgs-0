From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL: security updates 2029-09-29
Date: Wed, 30 Sep 2026 10:06:15 +0000
Message-ID: <568556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568556
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2824)

## [CVE-2026-54875](https://nvd.nist.gov/vuln/detail/CVE-2026-54875)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Non-Constant-Time SM2 Scalar Multiplication on ARM64 and RISC-V**
Issue summary: A non-constant-time optimized implementation of scalar
point multiplication is used for SM2 private key operations on ARM64 and
RISC-V platforms.

Impact summary: An attacker able to measure the time taken by, or to observe
the cache-line access pattern of SM2 signing or decryption on an affected
platform can learn information about the secret scalar.

CWE: CWE-208: Observable Timing Discrepancy

Description: On ARM64 and RISC-V processors, the SM2 curve uses an optimized
scalar multiplication implementation whose conditional branches and table
look ups are chosen according to the bits of the secret scalar. The execution
time and the cache-access pattern therefore depend on the long-term private
key (during SM2 decryption) or the per-signature nonce (during SM2 signature
generation), forming a timing and cache side-channel.

FIPS Impact: no
SM2 is not a FIPS algorithm and the optimized SM2 implementation is not part
of the FIPS module.

OpenSSL 4.0, 3.6, 3.5 and 3.4 are vulnerable to this issue on AArch64 and
RISC-V.

OpenSSL 3.0, 1.1.1 and 1.0.2 are not affected by this issue.

OpenSSL 4.0 users should upgrade to OpenSSL 4.0.3.
OpenSSL 3.6 users should upgrade to OpenSSL 3.6.5.
OpenSSL 3.5 users should upgrade to OpenSSL 3.5.9.
OpenSSL 3.4 users should upgrade to OpenSSL 3.4.8.

This issue was reported on 2 May 2026 by Abhinav Agarwal.
It was independently reported on 6 June 2026 by Feng Xue.
The fix was developed by Igor Ustinov.

-- cut (non-publishing metadata for internal use) --
Reported by: Abhinav Agarwal, Feng Xue
Fixed by: Igor Ustinov

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/9794ed473764839275cb701b4850f3c24d929c28) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/dddad955d5ff3e9507619cf4e0f13e9988e2197c) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/469f3e42629f4a0b5631796e20c66c92c138a3e8) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/3f01bbc28f7e08211fcdc797fd43816504f94257) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @andir, @thillux, @balsoft

## [CVE-2026-75806](https://nvd.nist.gov/vuln/detail/CVE-2026-75806)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Unauthenticated and Undersized DTLS 1.2 AEAD Record Causes DoS**
Issue summary: An established DTLS 1.2 association using an AEAD cipher suite
can be terminated by a single unauthenticated datagram whose encrypted
fragment is shorter than the mandatory explicit IV and authentication tag
overhead.

Impact summary: An attacker who can send a datagram that is routed to an
existing DTLS 1.2 association can tear that association down without knowing
any key material. This is a Denial of Service limited to the targeted
association. There is no memory safety or confidentiality impact.

CWE: CWE-1284: Improper Validation of Specified Quantity in Input

Description: In TLS 1.2 and DTLS 1.2 every record protected by an AEAD cipher
suite carries an explicit IV followed by the ciphertext and an authentication
tag. When decrypting such a record the record layer passed the record length to
the cipher implementation before checking that the record was long enough to
contain the explicit IV and the tag. For a record shorter than that overhead the
cipher implementation rejected the impossible length, and the record layer
treated this as an internal failure and raised a fatal internal_error alert
instead of treating the record as one that failed authentication.

In TLS 1.2 the same record causes a fatal internal_error alert instead of the
expected bad_record_mac alert. Since any undecryptable record already
terminates a TLS connection, this is a protocol conformance issue rather than
a security issue in TLS.

The fix validates the record length against the explicit IV and tag length
before any AEAD processing, so that TLS reports bad_record_mac and DTLS
silently discards the record.

FIPS impact: no
The affected code is outside the FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/04728a289a823e68137f88da016cb9ede307217d) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/050b275cd671a6eed1d6457642d41a5a77aab972) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/3a4589d015a9049d47b66f186cf50a8711343a1d) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/5af82fefbaf2b5fec2fc0e1d87f112844902f01d) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_1_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_1_1+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @andir, @thillux, @balsoft

## [CVE-2026-54872](https://nvd.nist.gov/vuln/detail/CVE-2026-54872)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Timing Side-Channel in Scalar Multiplication for Non-NIST EC Curves**
Issue summary: The generic elliptic-curve scalar multiplication used for
ECDSA and SM2 signature operations with curves that do not have a dedicated
implementation leaks information about the secret nonce through timing.

Impact summary: An attacker able to measure signing times may learn
information about the per-signature secret nonce, which over many signatures
can, via a lattice / Hidden Number Problem attack, lead to recovery of the
private key.

CWE: CWE-208: Observable Timing Discrepancy

Description: The generic elliptic-curve scalar multiplication used for
curves that do not have a dedicated constant-time implementation pads the
secret scalar with non-constant-time BIGNUM operations, so the time taken
depends on the value of the secret scalar derived from the ECDSA and SM2 nonce.

The leak is very small; observing it requires a large number of
measurements. The effect is largest for curves whose group order lies
on a machine-word boundary, such as brainpoolP384r1.

Applications using ECDSA signing over the Brainpool and other generic prime
curves, and SM2 signing on platforms that use the generic implementation,
are vulnerable to this issue.

The NIST curves P-256, P-384 and P-521 use dedicated constant-time
implementations and are not affected.

FIPS Impact: no
The FIPS modules are not affected: the approved NIST curves used in the FIPS
provider have dedicated constant-time implementations and do not use the
affected code path.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/8166827a78aad164a07aa86dea2b425403ced471) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/1a5bee8dc57430a2be69cd1ffe7fec6a62f4f179) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/3f7e1363dccec6f7732bb9e9fa471bb6e4aa68cb) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/7d83bc7764999dfd91b83b4f0815b45390422afd) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_1_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_1_1+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @andir, @thillux, @balsoft

## [CVE-2026-75805](https://nvd.nist.gov/vuln/detail/CVE-2026-75805)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**NULL Pointer Dereference in CMP Client Revocation Response Handling**
Issue summary: A CMP client that requests certificate revocation on the basis
of a PKCS#10 CSR may dereference a NULL pointer and terminate abnormally when
processing a crafted revocation response.

Impact summary: The NULL pointer dereference happens on a read which
leads to a crash and a Denial of Service for the affected client application.

CWE: CWE-476: NULL-pointer dereference

Description: A CMP client revoking a certificate has to tell the server which
certificate to revoke, and may do so by supplying a PKCS#10 CSR instead of the
certificate itself or its issuer name and serial number. This is
'openssl cmp -cmd rr -csr <file>' on the command line, or
OSSL_CMP_exec_RR_ses() with the certificate supplied via
OSSL_CMP_CTX_set1_p10CSR() through the API.

A CSR does not contain the issuer name and serial number of the certificate,
so the client does not send them. A server may optionally name the
certificate it revoked in its response, and the client then compares that
name against what it sent. Having sent neither an issuer name nor a serial
number, it has nothing to compare against, and a server returning a specially
crafted name causes the client to read from a NULL pointer and crash.

The revocation response is checked for valid message protection before
the affected code is reached, so an attacker must be a malicious or
compromised CMP server, or a man-in-the-middle in possession of the
secret used for message protection. Clients that identify the certificate
to be revoked by a certificate or by issuer and serial number rather
than by a PKCS#10 CSR are not affected.

FIPS impact: no
No FIPS modules are affected by this issue, as the CMP protocol
implementation is outside the OpenSSL FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/7ca0ccb5172a577e9b87267d77bfe21e5481a5e7) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/7588db7fef14209c3caa3a101d11a02006b19166) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/9eb2a8a9b86136cdb39d6d7d50644dd66941cdc3) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/abf02872a4b71767ecc72293424420f5b009190f) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @andir, @thillux, @balsoft

## [CVE-2026-54873](https://nvd.nist.gov/vuln/detail/CVE-2026-54873)

**QUIC STREAM Fragment Metadata DoS**
Issue summary: QUIC process may keep memory for QUIC packet
buffer for much longer period than necessary.

Impact summary: Remote peer can exploit this vulnerability
by sending maliciously crafted packets, making the local
QUIC stack to keep the memory for packet buffers allocated.
The time for which the memory remains allocated is entirely
under the control of the potentially malicious remote peer.

CWE: CWE-770: Allocation of Resources Without Limits or Throttling

Description: To save copy operation from the packet buffer to the
stream reassemble buffer the QUIC stack leaves the stream data
on the packet buffer waiting to be copied to a buffer provided
by the local receiving application. The QUIC stack releases
a reference to the packet buffer only after the data are copied
to the application buffer. This design is more efficient for
legitimate data transfers but enables an attacker to allocate a lot
more memory than actually required by the data kept in the receiving
stream buffer.

To mitigate the vulnerability, the QUIC stack now calculates
and monitors memory overhead for every stream. The memory overhead
for a single stream frame is calculated as a difference between the
size of the whole packet that carries the stream frame and the size
of the stream frame itself. The memory overhead for a single stream
frame is added to the total (cumulative) memory overhead QUIC stack
keeps for each stream. Once the cumulative memory overhead exceeds
64kB, the QUIC stack moves the stream frame data from the packet
buffer to the stream buffer, starting with the next packet received.

FIPS impact: no
The FIPS module is not affected as the QUIC implementation is outside of
the OpenSSL FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/1f643b8bc735487b500a1f68a7fb3a22d5e38e23) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/7127fb10888b49711c63128a09e524c0d2d5d0b2) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/279e7ee1392af98785746788168749491c74bd53) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/3ea6213e050e938ecbbf8c4eff32bec2736780eb) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-84782](https://nvd.nist.gov/vuln/detail/CVE-2026-84782)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**DTLS Retransmits Handshake Messages From a Stale Buffer Offset**
Issue summary: The DTLS retransmission logic does not correctly handle
a handshake message write that is suspended part-way through.
The retransmitted message can be read past the message buffer and
the retransmission overwrites the internal state the suspended write
needs to resume correctly.

Impact summary: The retransmitted message can disclose a heap memory
to the peer as plaintext handshake data or cause a crash and a Denial
of Service when the read reaches an unmapped memory region.

CWE: CWE-125: Out-of-bounds Read

Description: DTLS handshake messages can be written out in multiple
fragments, and a write can suspend mid-message (returning WANT_WRITE)
if the underlying transport temporarily cannot accept more data. While
such a write is suspended, the DTLS retransmission timer may
independently fire and ask the retransmission logic to resend an
earlier, already-acknowledged-as-sent message from its retransmit
queue.

The retransmission logic reused the same internal buffer and position
tracking as the message that was still being written, without
resetting the position back to the start of the message being
retransmitted. As a result the retransmission was read starting from
wherever the suspended write had left off, producing a mislabelled
message whose body was leftover bytes from the other, larger message
still in flight - content that was never meant to be sent at that
point, and which could run past the end of the allocated buffer.

Separately, even when the retransmission is positioned correctly,
allowing it to run to completion while another write is suspended
overwrites the same shared bookkeeping that the suspended write
depends on to resume. When the application later resumes the
suspended write (via a subsequent SSL_read(), SSL_write(),
SSL_accept(), or SSL_connect() call), it finds that bookkeeping in a
state inconsistent with the message and aborts the process in
a debugging build.

The fix resets the retransmission's read position to the start of the
message before resending, and skips retransmission entirely whenever a
handshake write is still suspended, deferring to the next call that
resumes it instead.

FIPS impact: no
The affected code is outside the FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/d951e02ede8f6a6ff8150546db44b34f0518192c) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/a383dafdd754eb5b22bf45e37e1bff9d07277a58) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/906cf0ef1c85ca40ce69163e9086d6d3fe292943) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/9f6b34422af7eb5dac61322e33dac1ae989fa628) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_1_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_1_1+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-75804](https://nvd.nist.gov/vuln/detail/CVE-2026-75804)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**QUIC Connection-Level Flow Control is Not Enforced for Streams**
Issue summary: OpenSSL QUIC stack does not enforce connection
level flow control for streams. Remote peers may send more bytes
as long as they fit within the stream flow control limits.

Impact summary: A malicious remote peer may exploit the lack of connection
flow control for streams to make the QUIC stack receive ~100MB of memory
instead of 768 KiB (default flow control window size).

CWE: CWE-770: Allocation of Resources Without Limits or Throttling

Description: The local QUIC stack advertises two flow control limits
to its remote peer: stream flow control limit and connection flow
control limit. The remote peer must follow both limits when transmitting
stream data.

Whenever the local QUIC stack receives a stream frame, it validates
that the size of the received stream frame stays within flow control limits.
If either limit is exceeded (stream level or connection level), then
the QUIC stack must close the connection with a flow control error.

The vulnerable OpenSSL QUIC stack enforces the stream-level but not
the connection-level limit. To exploit the issue, three conditions must be met:
  - the remote peer opens several streams
  - each stream must stay within the stream-level flow control limit
  - there must be no zero-offset byte sent on any of the streams
    (to prevent the vulnerable QUIC stack from consuming data).
By meeting the conditions above, the remote peer may make the local stack
allocate 2 x MAX_STREAMS x (stream flow control limit) bytes
of memory. MAX_STREAMS defaults to 100, and the limit applies to both
bidirectional and unidirectional streams, making it 200 in total. The default
flow control window for a stream is 512kB. The remote peer may
force the vulnerable QUIC stack to allocate 100MB of heap per connection.

FIPS impact: no
The FIPS module is not affected as the QUIC implementation is outside of
the OpenSSL FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/64d3102fb5b54311e92517f26ba00169d719e74a) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/2e8f54666b3fb7b05ff5f58aa6cac9285163654e) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/4533ee8a5686c953ed3b644738ac4bdf20806538) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/f9eaecf5bdd6692da052bc65b0332af2a938ac03) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-42772](https://nvd.nist.gov/vuln/detail/CVE-2026-42772)

**Potential CPU DoS via O(n^2) Fragment Reassembly in QUIC**
Issue summary: The QUIC stream reassembly algorithm performance deteriorates
progressively as packets are arriving out of order. The worst case has
a quadratic complexity proportional to the number of stream frames kept in
the buffer for the received stream data.

Impact summary: A remote QUIC peer that completes the handshake can create
a connection-scoped CPU pressure and potentially a Denial of Service using
compliant STREAM frames inside the advertised receive window, with low
attacker bandwidth.

CWE: CWE-407: Inefficient Algorithmic Complexity

Description: OpenSSL manages received QUIC stream fragments using a
doubly-linked list. While it optimizes for append operations (at the end of
the list), it falls back to a head-to-tail linear search for any fragment
that does not immediately follow the current `tail`.

By manipulating the sequence of offsets, an attacker can force the server
to perform O(n^2) operations, consuming excessive CPU time for the
QUIC process.

FIPS impact: no
The FIPS module is not affected as the QUIC implementation is outside of
the OpenSSL FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/f42ae513bbda513b3c121d54834040ee4a0eae1a) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/32d0ed8afe1b8c3e7ece725b44663da3d7087a09) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/ca8402e273af4de5b3f04fa61a0f0c02ce3ae20e) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/eb2becc0a4baea7f3050a247834d0e5c2ebe1773) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-35189](https://nvd.nist.gov/vuln/detail/CVE-2026-35189)

**Excessive Memory Allocation in Relative CRLDP Processing**
Issue summary: A certificate with many nameRelativeToCRLIssuer CRL
distribution points causes disproportionate heap growth when OpenSSL caches
X.509 extensions.

Impact summary: Receiving a crafted certificate from a malicious peer can lead
to significant memory pressure and possible Denial of Service in clients or
in servers that solicit client certificates.

CWE: CWE-770: Allocation of Resources Without Limits or Throttling

Description: A certificate or a set of certificates that fits under the limit for
size of certificates accepted from the peer (~100 KiB) can result in allocation
of several hundred MiB of resident memory on the receiving side
during a normal TLS handshake.  This may be enough to crash the client or
server, if multiple concurrent connections lead to similarly large memory
allocations.

The fix postpones processing of the CRL distribution points extensions in
certificates to the time when the processed value is required for CRL processing.
This avoids keeping large memory allocations for a long time when such
certificates are received.

FIPS impact: no
The affected code is outside the FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/2b93c73b2c70ddc4c61c5e4bfaaa6bd71379eb84) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/8e0efc7549b7ff8246d40e585e3fd604f728473f) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/3842516cc15e8b2cf55747011045e77547e71d89) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/c72ae182cac17a82e4246c6ecd4e9c4ec3586ec9) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_1_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_1_1+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-84784](https://nvd.nist.gov/vuln/detail/CVE-2026-84784)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**QUIC: Unbounded RETIRE_CONNECTION_ID Backlog**
Issue summary: A malicious remote peer may flood the local QUIC
stack with NEW_CONNECTION_ID frames by avoiding a limit check on
how many connection IDs the remote QUIC stack can use.

Impact summary: The local QUIC stack sends a RETIRE_CONN_ID frame
for every NEW_CONNECTION_ID frame it receives. The RETIRE_CONN_ID
frame is dispatched via the Control Frame Queue (CFQ). If the remote
peer also withholds ACKs, then it can force the local stack
to allocate ~400MB (depending on ACK delay).

CWE: CWE-770: Allocation of Resources Without Limits or Throttling

Description: RFC 9000 sections 5.1.1 and 5.1.2 [1] describe the mechanism
by which a remote peer can notify the local QUIC stack to change the
destination connection ID (a.k.a. CID) the local stack uses to
identify the connection at the remote peer. Each CID is associated
with a sequence number. The sequence number is transmitted
in NEW_CONNECTION_ID and RETIRE_CONNECTION_ID frames to identify the CID
which is being either associated with a connection or retired.

The remote peer sends a NEW_CONNECTION_ID frame to let the local stack know
a new CID is being associated with an existing connection. The
NEW_CONNECTION_ID frame carries the new CID, its sequence number, and the
retire-prior-to number. The retire-prior-to identifies existing
CIDs that are to be retired. The local QUIC stack must send a
RETIRE_CONNECTION_ID for every destination CID whose sequence number
is less than retire-prior-to. The CID becomes retired after the
local stack receives an ACK for its RETIRE_CONNECTION_ID frame.

Although the OpenSSL QUIC stack supports at most one destination CID
for every connection, it can be tricked into processing more than
one RETIRE_CONNECTION_ID frame per connection. The OpenSSL QUIC
stack currently retires the destination CID as soon as it receives
the NEW_CONNECTION_ID, while in fact the destination CID must
be retired after an ACK for the RETIRE_CONNECTION_ID frame is received.
Correcting the flawed logic also fixes the backlog growth.

[1] https://datatracker.ietf.org/doc/html/rfc9000#name-issuing-connection-ids

FIPS impact: no
The FIPS module is not affected as the QUIC implementation is outside of
the OpenSSL FIPS module boundary.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/e9e5155833fa968bee50024bf9ca3a185ab599fe) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/4685c914b0d410b1034f40b547c95bc95e7a380a) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/dba3c48d653c64fcbc9070a17a0ee2b3e2f3af1f) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/9a30fe0fba195c14e5b87bf93c0d0fdb70373806) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-35191](https://nvd.nist.gov/vuln/detail/CVE-2026-35191)

**QUIC Unvalidated Amplification Credit may be Over Accounted**
Issue summary: The OpenSSL QUIC server, when configured to not preform address
validation, can be forced to count incoming packets multiple times in its
unvalidated credit computation, leading to a violation of the RFC 9000
unvalidated connection amplification limit of 3 times the amount of data
received.

Impact summary: A remote attacker able to spoof packets to a server using the
OpenSSL QUIC implementation might use the server for an amplification of
a DDoS attack.

CWE: CWE-440: Expected Behavior Violation

Description: OpenSSL's QUIC stack, when operating as a server, enforces client
address validation (RFC 9000, Section 8), to confirm the peer address is not
used for a traffic amplification attack.  If this feature is disabled on the
server, the QUIC stack limits the amount of server data that can be sent to 3
times the amount of data received from the peer address, until such time as the
TLS handshake is completed.

The OpenSSL QUIC server, when operating in non-validation mode, adds the
length of the whole datagram received to the unvalidated credit limit when
processing each QUIC packet in the datagram. A remote peer may,
after establishing a connection with an initial client hello frame, send a
subsequent datagram containing multiple QUIC packets, leading the server to
account the entire datagram length for each packet in the datagram, resulting
in the server believing that the peer has sent more data than it actually has,
thereby violating the 3x amplification limit mandated by the RFC.

FIPS impact: no
As the QUIC stack lives outside the FIPS module boundary, no FIPS modules
are affected by this CVE.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/e44292e58b090014232ef75bd400393851b24d1a) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/2de4c35fb13fc58f43fd8dc1d261700472ce72e5) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/0fe4442d4f8ea3af8a174046dae176e0d4717239) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @balsoft, @thillux, @andir

## [CVE-2026-77696](https://nvd.nist.gov/vuln/detail/CVE-2026-77696)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Timing Side-Channel in SM2 Signature Generation**
Issue summary: SM2 signature generation uses non-constant-time arithmetic
on secret values, forming a timing side-channel.

Impact summary: An attacker able to measure SM2 signing times may learn
information about the per-signature secret nonce, which over many signatures
can, via a lattice / Hidden Number Problem attack, lead to recovery of the
private key.

CWE: CWE-208: Observable Timing Discrepancy

Description: SM2 signature generation computes the signature value using
variable-time BIGNUM operations on the secret nonce and the private key, so
the time taken to produce an SM2 signature depends on these secret values,
forming a timing side-channel.

Applications performing SM2 signature generation are affected on all
platforms.

FIPS Impact: no
SM2 is not a FIPS algorithm.

### References

- [OpenSSL Advisory](https://openssl-library.org/news/secadv/20260929.txt) (`vendor-advisory`)
- [4.0.3 git commit](https://github.com/openssl/openssl/commit/20b20628d39b2dcc4677194bd68c7c060fa598cb) (`patch`)
- [3.6.5 git commit](https://github.com/openssl/openssl/commit/1c4aed808a7aea32d2d013049c2e0d9fef164fc9) (`patch`)
- [3.5.9 git commit](https://github.com/openssl/openssl/commit/6b90445a56b99a328ac1feba058abf976504f440) (`patch`)
- [3.4.8 git commit](https://github.com/openssl/openssl/commit/419f5cb519721dceed393dbc524d79e487c72e64) (`patch`)

### Affected packages

- `openssl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3+in%3Atitle+-%3E+in%3Atitle))
- `openssl_1_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_1_1+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_5+in%3Atitle+-%3E+in%3Atitle))
- `openssl_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_3_6+in%3Atitle+-%3E+in%3Atitle))
- `openssl_4_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_4_0+in%3Atitle+-%3E+in%3Atitle))
- `openssl_oqs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_oqs+in%3Atitle+-%3E+in%3Atitle))
- `openssl_legacy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openssl_legacy+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @pyrox0, @andir, @thillux, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568556
