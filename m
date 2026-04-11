From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wolfSSL EVP ChaCha20-Poly1305 AEAD authentication tag
Date: Sat, 11 Apr 2026 08:52:23 +0000
Message-ID: <508899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508899
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5479](https://nvd.nist.gov/vuln/detail/CVE-2026-5479)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1069)
- affected package maintainers: cc @fabaff, @vifino

## Description

In wolfSSL's EVP layer, the ChaCha20-Poly1305 AEAD decryption path in wolfSSL_EVP_CipherFinal (and related EVP cipher finalization functions) fails to verify the authentication tag before returning plaintext to the caller. When an application uses the EVP API to perform ChaCha20-Poly1305 decryption, the implementation computes or accepts the tag but does not compare it against the expected value.

## References

- https://github.com/wolfSSL/wolfssl/pull/10102

Affected packages
- `wolfssl` (5.9.0@nixos-25.11, 5.9.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508899
