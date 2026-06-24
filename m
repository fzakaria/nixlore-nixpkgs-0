From: "netanmangal" <netanmangal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PQC readiness: deprecate OpenSSL 3.0 (EOL Sept 2026), document hybrid PQ key exchange in nginx
Date: Wed, 24 Jun 2026 22:18:30 +0000
Message-ID: <535087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535087
X-GitHub-Login: netanmangal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS should prepare for the post-quantum cryptography (PQC) transition mandated by multiple regulatory bodies. This issue tracks two immediate, low-risk changes and documents the broader roadmap.

### Regulatory Context

Two major regulatory mandates now set hard deadlines for PQC adoption:

1. **ANSSI (France)** will stop certifying products that do not support PQC from **2027**. Their position paper ([ANSSI views on the PQC transition](https://cyber.gouv.fr/en/publications/anssi-views-post-quantum-cryptography-transition)) requires hybrid key exchange (classical + PQC) as the minimum acceptable configuration.

2. **US Executive Order 14409** (June 2025, extended 2026) mandates PQC for all federal information systems:
   - **Key establishment**: ML-KEM (FIPS 203) by **2030**
   - **Digital signatures**: ML-DSA (FIPS 204) / SLH-DSA (FIPS 205) by **2031**
   - Agencies must inventory all cryptographic assets and submit migration plans

These deadlines are close enough that infrastructure software must begin the transition now.

### Current State in nixpkgs

nixpkgs is already well-positioned for PQC:

- **Default OpenSSL is 3.6.2** (`openssl_3_6`), which supports ML-KEM natively
- **`openssl_3_5`** (LTS until 2030) and **`openssl_4_0`** are available
- **nginx `recommendedTlsSettings`** already configures `X25519MLKEM768` in the Groups directive (hybrid PQ key exchange)
- **`openssl_oqs`** exists as an overlay with the OQS provider for additional PQC algorithms

### Proposed Changes

#### 1. Mark OpenSSL 3.0 as approaching EOL (implemented in branch)

OpenSSL 3.0.x reaches end of life on **September 7, 2026**. After that date it will not receive security fixes. Add a `knownVulnerabilities` entry to `openssl_3`, mirroring the existing `openssl_1_1` EOL notice:

```nix
extraMeta = {
  license = lib.licenses.asl20;
  knownVulnerabilities = [
    "OpenSSL 3.0 reaches end of life on 2026/09/07 and will not receive security fixes after that date. Migrate to openssl_3_5 or openssl_3_6. See https://openssl-library.org/policies/general/versioning-policy/"
  ];
};
```

Packages still pinned to `openssl_3`: `sgxs-tools`, `plasticscm-client-gui`, `plasticscm-client-core`, `intune-portal`, `fortanix-sgx-tools`, `binwalk`.

#### 2. Document PQC in nginx recommendedTlsSettings (implemented in branch)

The `recommendedTlsSettings` option description currently just says "Enable recommended TLS settings." Expand it to explain that X25519MLKEM768 hybrid PQ key exchange is included and reference the regulatory drivers.

#### 3. Future work (not in this PR)

- Consider making `recommendedTlsSettings = true` the default for new NixOS installations
- Add NixOS module options for PQC-specific TLS configuration (e.g., PQ-only mode for TLS 1.3)
- Migrate packages pinned to `openssl_3` to `openssl_3_5` or `openssl_3_6`
- Add ML-DSA / SLH-DSA signature support documentation as ecosystem tooling matures
- Consider adding a `security.pqc` module namespace for system-wide PQC policy

### Branch

`pqc/openssl-3.5-nginx-x25519mlkem768` with two signed-off commits:
1. `openssl_3: add EOL deprecation notice for 2026-09-07`
2. `nixos/nginx: document PQC key exchange in recommendedTlsSettings`

This issue is co-authored by Claude Opus 4.8.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535087
