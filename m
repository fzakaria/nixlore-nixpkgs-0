From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sereal::Decoder versions before 5.005 for Perl allow heap out-of-bounds read via crafted input
Date: Mon, 01 Jun 2026 09:38:48 +0000
Message-ID: <526687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526687
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8796](https://nvd.nist.gov/vuln/detail/CVE-2026-8796)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1815)
- affected package maintainers: cc @thoughtpolice

## Description

Sereal::Decoder versions before 5.005 for Perl allow heap out-of-bounds read via crafted input.

In Perl/Decoder/srl_decoder.c, srl_read_object() and srl_read_hash() process a COPY tag, a back-reference whose target byte the decoder re-decodes as a fresh tag. When that target byte matches the SHORT_BINARY pattern (an inline string whose length is encoded in the low bits of the tag), the resulting read is not bounded to precede the COPY tag's own offset and can run past the end of the input buffer. An attacker controlled COPY offset can land inside a previously decoded value rather than on a tag boundary, planting a byte that the decoder reads as a SHORT_BINARY tag and consuming up to 31 following bytes from the heap as a class name (OBJECT path) or hash key (HASH path).

## References

- https://github.com/Sereal/Sereal/commit/303a2c69cdba80bf37a3ff43461e0aa78198a7a3.patch (`patch`)
- https://metacpan.org/release/YVES/Sereal-Decoder-5.005/changes (`release-notes`)

Affected packages
- `perlPackages.SerealDecoder` (5.004@nixos-25.11, 5.004@nixos-unstable)
- `perl5Packages.SerealDecoder` (5.004@nixos-unstable)
- `perl538Packages.SerealDecoder` (5.004@nixos-25.11)
- `perl540Packages.SerealDecoder` (5.004@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526687
