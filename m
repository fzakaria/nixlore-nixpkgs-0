From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple issues in Ceph<20.2.4
Date: Sat, 05 Sep 2026 15:30:21 +0000
Message-ID: <560235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560235
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2523)

## [CVE-2026-54330](https://nvd.nist.gov/vuln/detail/CVE-2026-54330)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Ceph RGW SigV4 handler accepts unsigned x-amz-* headers on presigned requests, allowing privilege escalation**
Ceph is an open-source distributed storage platform providing object, block, and file storage. In versions prior to 20.2.4 and 19.2.6, the Ceph Object Gateway (RGW) SigV4 handler does not reject requests that carry x-amz-* headers absent from the signed header set, allowing anyone holding a presigned URL to attach arbitrary unsigned x-amz-* headers that RGW will honor. AWS S3 requires every x-amz-* header on a SigV4 request to be signed and rejects requests bearing additional unsigned headers, but RGW validates only the headers listed in X-Amz-SignedHeaders and ignores any extra ones, so they take effect without being covered by the signature. By adding such headers to a presigned PUT URL, an attacker can grant themselves more capabilities than the URL's signer intended and escalate their privileges. This issue is fixed in versions 20.2.4 and 19.2.6.

### References

- [https://github.com/ceph/ceph/security/advisories/GHSA-rmjq-ffrm-j6vj](https://github.com/ceph/ceph/security/advisories/GHSA-rmjq-ffrm-j6vj) (`x_refsource_CONFIRM`)
- [https://github.com/ceph/ceph/commit/5837aa8e60471128dbb672b0ff6f1b1feebe08a7](https://github.com/ceph/ceph/commit/5837aa8e60471128dbb672b0ff6f1b1feebe08a7) (`x_refsource_MISC`)
- [https://github.com/ceph/ceph/commit/5978c866d4a0812fbb024745c4f1e79aaecd6c6a](https://github.com/ceph/ceph/commit/5978c866d4a0812fbb024745c4f1e79aaecd6c6a) (`x_refsource_MISC`)

### Affected packages

- `ceph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ceph+in%3Atitle+-%3E+in%3Atitle))
  - 20.2.1@nixos-26.05
  - 20.2.2@nixos-unstable
Affected package maintainers: cc @krav, @adevress, @alexanderkjeldaas, @johanot, @nh2, @benaryorg

## [CVE-2026-50152](https://nvd.nist.gov/vuln/detail/CVE-2026-50152)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Ceph Monitor subscription handler improperly authorizes config-key store reads, exposing cluster secrets to read-only users**
Ceph is an open-source distributed storage platform providing object, block, and file storage. In versions prior to 20.2.4 and 19.2.6, the Monitor subscription handler fails to properly authorize access to the configuration-key store, allowing any CephX user with only  `mon allow r` capabilities to read the entire store by sending a single crafted MMonSubscribe message. The config-key store holds sensitive secrets including OSD LUKS disk-encryption passphrases and, on cephadm-managed clusters, the SSH private key that cephadm uses to reach every host in the cluster. Because that key grants root on every node under the default cephadm configuration, a low-privileged read-only account can escalate to full cluster and host compromise. This issue is fixed in versions 20.2.4 and 19.2.6

### References

- [https://github.com/ceph/ceph/security/advisories/GHSA-rg9p-5xcp-wm8h](https://github.com/ceph/ceph/security/advisories/GHSA-rg9p-5xcp-wm8h) (`x_refsource_CONFIRM`)
- [https://github.com/ceph/ceph/commit/d971bb2b6199f70b1708a20a63fa944ee7a94727](https://github.com/ceph/ceph/commit/d971bb2b6199f70b1708a20a63fa944ee7a94727) (`x_refsource_MISC`)
- [https://github.com/ceph/ceph/commit/f2840d2fd338ab5de2865f0f78684bbf7b888c84](https://github.com/ceph/ceph/commit/f2840d2fd338ab5de2865f0f78684bbf7b888c84) (`x_refsource_MISC`)

### Affected packages

- `ceph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ceph+in%3Atitle+-%3E+in%3Atitle))
  - 20.2.1@nixos-26.05
  - 20.2.2@nixos-unstable
Affected package maintainers: cc @krav, @adevress, @alexanderkjeldaas, @johanot, @nh2, @benaryorg

## [CVE-2025-30156](https://nvd.nist.gov/vuln/detail/CVE-2025-30156)

**8.9 HIGH** | CVSS:3.1/AV:A/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**Ceph: AES-CBC misuse in CephX and RADOSGW enables authentication bypass and credential forgery**
Ceph is an open-source distributed storage platform providing object, block, and file storage. In versions prior to 20.2.4 and 19.2.6, the CephX authentication protocol encrypts tickets with AES-128-CBC in an unauthenticated mode that uses a hard-coded initialization vector and no message authentication, allowing an attacker to forge credentials and gain cluster-wide access. Because the ciphertext is malleable and the monitor will encrypt attacker-chosen entity names, an attacker holding one low-privilege key and able to observe CephX traffic can use the monitor as an encryption oracle and splice ciphertext blocks into valid tickets for privileged entities such as Manager, MDS, and OSD. The same lack of authentication also lets an attacker with CephX permissions escalate privileges by flipping a single bit in a service ticket to set its allow_all field to true. This issue is fixed in versions 20.2.4 and 19.2.6.

### References

- [https://github.com/ceph/ceph/security/advisories/GHSA-7q3q-3975-qw3q](https://github.com/ceph/ceph/security/advisories/GHSA-7q3q-3975-qw3q) (`x_refsource_CONFIRM`)
- [https://github.com/ceph/ceph/commit/2ba086255de09c8b95177717cc7e9dd4377e2f0f](https://github.com/ceph/ceph/commit/2ba086255de09c8b95177717cc7e9dd4377e2f0f) (`x_refsource_MISC`)
- [https://github.com/ceph/ceph/commit/3078188a7bdd89e2975280f2a906c71c2f6effd6](https://github.com/ceph/ceph/commit/3078188a7bdd89e2975280f2a906c71c2f6effd6) (`x_refsource_MISC`)

### Affected packages

- `ceph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ceph+in%3Atitle+-%3E+in%3Atitle))
  - 20.2.1@nixos-26.05
  - 20.2.2@nixos-unstable
Affected package maintainers: cc @krav, @adevress, @alexanderkjeldaas, @johanot, @nh2, @benaryorg

## [CVE-2026-39944](https://nvd.nist.gov/vuln/detail/CVE-2026-39944)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Ceph: CephX AES Authentication error**
Ceph is an open-source distributed storage platform providing object, block, and file storage. In versions prior to 20.2.4 and 19.2.6, the RADOS Gateway (RGW) protects STS session tokens with an AES-128-CBC handler that provides no message authentication, allowing an attacker who holds any valid STS token to tamper with it undetected and escalate to full RGW administrative access. Because the ciphertext is unauthenticated, the attacker can perform a CBC bit-flip on the acct_type, perm_type, and is_admin fields of their own token, and a forged is_admin value triggers a global administrative override that bypasses all capability checks. The attack is reachable remotely over the RGW S3 endpoint and is a self-contained modification of a token the attacker already possesses, requiring no encryption oracle and no network observation. It requires only a single valid STS token, which need not carry any elevated privileges, with STS enabled. This issue is fixed in versions 20.2.4 and 19.2.6.

### References

- [https://github.com/ceph/ceph/security/advisories/GHSA-j73r-qrgx-jvq2](https://github.com/ceph/ceph/security/advisories/GHSA-j73r-qrgx-jvq2) (`x_refsource_CONFIRM`)
- [https://github.com/ceph/ceph/releases/tag/v19.2.6](https://github.com/ceph/ceph/releases/tag/v19.2.6) (`x_refsource_MISC`)
- [https://github.com/ceph/ceph/releases/tag/v20.2.4](https://github.com/ceph/ceph/releases/tag/v20.2.4) (`x_refsource_MISC`)

### Affected packages

- `ceph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ceph+in%3Atitle+-%3E+in%3Atitle))
  - 20.2.1@nixos-26.05
  - 20.2.2@nixos-unstable
Affected package maintainers: cc @krav, @adevress, @alexanderkjeldaas, @johanot, @nh2, @benaryorg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560235
