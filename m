From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netatalk: security issues < 4.5.2
Date: Sat, 21 Nov 2026 12:53:25 +0000
Message-ID: <591281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591281
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3585)

## [CVE-2026-49388](https://tracker.security.nixos.org/suggestions/by-id/76396) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-49388))

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Netatalk: Heap out-of-bounds read in afpd Spotlight RPC unmarshalling via unbounded toc_index in sl_unpack_loop()**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 3.1.0 until 4.5.0, sl_unpack_loop in etc/afpd/spotlight_marshalling.c uses an attacker-controlled Spotlight table-of-contents index during FPSpotlightRPC without checking it against the number of entries or the remaining dsi->commands buffer. An authenticated AFP client with access to a Spotlight-enabled volume can choose a large toc_index whose multiplication and addition produce an out-of-range address, causing an attacker-influenced heap read and reliably crashing the worker serving that session. The earlier CVE-2026-44066 remediation bounded recursion depth and toc_offset but did not bound toc_index. This issue is fixed in version 4.5.0.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-5fvw-g64v-r556](https://github.com/Netatalk/netatalk/security/advisories/GHSA-5fvw-g64v-r556) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/117c7679642a0b4c986ea68d51f6a7fc655527fd](https://github.com/Netatalk/netatalk/commit/117c7679642a0b4c986ea68d51f6a7fc655527fd) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0) (`x_refsource_MISC`)

## [CVE-2026-62318](https://tracker.security.nixos.org/suggestions/by-id/76426) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62318))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Netatalk: afpd DHX2 UAM pre-authentication use-after-free and double-free via repeated FPLoginCont**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 2.0.0 until 4.5.1, the DHX2 and DHX2-PAM authentication state machine in etc/uams/uams_dhx2_pam.c permits logincont1 to be invoked again with the same FPLoginCont retID after it has released the global gcry_mpi_t Ra object. When DHX2 or DHX2PAM is enabled in the UAM list, a remote attacker without valid AFP credentials can repeat the first continuation step, causing gcry_mpi_powm to dereference the freed Ra value and gcry_mpi_release to free it again in a privileged afpd worker. The demonstrated result is a repeatable pre-authentication worker crash, and the use-after-free and double-free provide a plausible allocator exploitation primitive although code execution was not demonstrated. This issue is fixed in version 4.5.1.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-5wp7-47vr-j2mh](https://github.com/Netatalk/netatalk/security/advisories/GHSA-5wp7-47vr-j2mh) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/c2ea1f459d85c17a43378ea85a19912ce5eb3dd1](https://github.com/Netatalk/netatalk/commit/c2ea1f459d85c17a43378ea85a19912ce5eb3dd1) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/commit/fe0a2b72a64b4f0291fa1ca8c049f56b5081d65a](https://github.com/Netatalk/netatalk/commit/fe0a2b72a64b4f0291fa1ca8c049f56b5081d65a) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1) (`x_refsource_MISC`)

## [CVE-2026-62320](https://tracker.security.nixos.org/suggestions/by-id/76441) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62320))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Netatalk: afpd unauthenticated DSI request smuggling via silent dsi_len truncation in dsi_tcp_open()**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 1.5.0 until 4.5.1, dsi_tcp_open in libatalk/dsi/dsi_tcp.c silently limits the bytes read from an unauthenticated DSI frame received on TCP/548 to server_quantum when the attacker-controlled dsi_len is larger, without rejecting the frame or draining the declared remainder. The same silent dsi_len truncation pattern exists in libatalk/dsi/dsi_stream.c. The leftover bytes remain queued on the TCP connection and the next dsi_stream_receive call interprets them as a new DSI header and payload, allowing a remote unauthenticated attacker to smuggle one or more additional attacker-controlled DSI frames into the same connection. This issue is fixed in version 4.5.1.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-5gqf-6pmp-7932](https://github.com/Netatalk/netatalk/security/advisories/GHSA-5gqf-6pmp-7932) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/2128c2ba3664bdbbe70dd0c92d58328e69e77973](https://github.com/Netatalk/netatalk/commit/2128c2ba3664bdbbe70dd0c92d58328e69e77973) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/commit/cc0a9d16d664745379da03f13e5b67cdd8f02733](https://github.com/Netatalk/netatalk/commit/cc0a9d16d664745379da03f13e5b67cdd8f02733) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1) (`x_refsource_MISC`)

## [CVE-2026-62319](https://tracker.security.nixos.org/suggestions/by-id/76467) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62319))

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Netatalk: afpd authenticated DSIWrite request smuggling due to missing dsi_doff <= dsi_len validation**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 1.5.0 until 4.5.1, dsi_stream_receive in libatalk/dsi/dsi_stream.c independently clamps dsi_doff and dsi_len for DSIWrite requests without enforcing that the data offset is no greater than the declared frame length. An authenticated AFP client can send dsi_doff greater than dsi_len, causing the receiver to consume bytes from a queued subsequent frame before libatalk/dsi/dsi_write.c detects the inconsistency. The irreversible stream desynchronization lets the attacker control the next parsed DSI header and payload and corrupts protocol framing for the connection. This issue is fixed in version 4.5.1.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-h2jj-64fr-9grq](https://github.com/Netatalk/netatalk/security/advisories/GHSA-h2jj-64fr-9grq) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/2128c2ba3664bdbbe70dd0c92d58328e69e77973](https://github.com/Netatalk/netatalk/commit/2128c2ba3664bdbbe70dd0c92d58328e69e77973) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/commit/cc0a9d16d664745379da03f13e5b67cdd8f02733](https://github.com/Netatalk/netatalk/commit/cc0a9d16d664745379da03f13e5b67cdd8f02733) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1) (`x_refsource_MISC`)

## [CVE-2026-110780](https://tracker.security.nixos.org/suggestions/by-id/76526) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-110780))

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

**Netatalk: Spotlight mdssvc: NULL-pointer dereference in RPC request handlers**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 3.1.0 until 4.5.2, the Spotlight RPC consumer handlers sl_rpc_fetchAttributeNamesForOIDArray, sl_rpc_storeAttributesForOIDArray, and sl_rpc_fetchAttributesForOIDArray in etc/afpd/spotlight.c dereference the first element of a decoded sl_cnids_t without checking whether the inner CNID array is empty. An authenticated AFP client, or a guest when guest AFP access is enabled, can send a crafted SPOTLIGHT_CMD_RPC whose outer CNIDS length is greater than 16 while its inner count is zero, causing sl_unpack_cnids to create an empty DALLOC_CTX and the consumer to dereference dd_talloc_array[0]. The affected afpd child crashes, normally limiting denial of service to the attacker's session, and no memory write or code execution was demonstrated. This issue is fixed in version 4.5.2.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-c29x-w8xm-2w8x](https://github.com/Netatalk/netatalk/security/advisories/GHSA-c29x-w8xm-2w8x) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/Netatalk/netatalk/commit/888bdaff8dfe97c0e6d3566e7671c196fd4f2fc8](https://github.com/Netatalk/netatalk/commit/888bdaff8dfe97c0e6d3566e7671c196fd4f2fc8) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/commit/e07befa6a66a5debe203b010a39a6cd99be06938](https://github.com/Netatalk/netatalk/commit/e07befa6a66a5debe203b010a39a6cd99be06938) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-2](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-2) (`x_refsource_MISC`)

## [CVE-2026-49389](https://tracker.security.nixos.org/suggestions/by-id/76757) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-49389))

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Netatalk: Heap in-arena over-read in afpd CatSearch via unbounded spec_len in afp_catsearch()**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 2.0.0 until 4.5.0, afp_catsearch in etc/afpd/catsearch.c computes the spec2 pointer for FPCatSearch and FPCatSearchExt from the unvalidated 16-bit spec_len request field without checking it against the remaining input length. An authenticated AFP client can cause the CatSearch handler to read stale bytes beyond the supplied request data. The bytes are used only as internal comparison criteria and are not returned to the client, and testing under standard server quantum settings did not demonstrate a crash or information disclosure. This issue is fixed in version 4.5.0.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-xxv4-7f4m-g2g9](https://github.com/Netatalk/netatalk/security/advisories/GHSA-xxv4-7f4m-g2g9) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/39bd5c0fc78b21c05e3eac2501ae92290c61f3f0](https://github.com/Netatalk/netatalk/commit/39bd5c0fc78b21c05e3eac2501ae92290c61f3f0) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0) (`x_refsource_MISC`)

## [CVE-2026-110779](https://tracker.security.nixos.org/suggestions/by-id/76831) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-110779))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Netatalk: Spotlight sl_createCNIDArray(): type-confusion heap out-of-bounds read on mixed-type kMDQueryItemArray**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 3.1.0 until 4.5.2, sl_createCNIDArray in etc/afpd/spotlight.c assumes every element of kMDQueryItemArray points to an eight-byte uint64_t and copies sizeof(uint64_t) bytes from the indexed p->dd_talloc_array element without validating the element's talloc type or allocation size. An authenticated AFP client with access to a Spotlight-enabled volume can use FPSpotlightRPC to supply a mixed-type sl_array_t containing a shorter boolean, nil, or string element, and an unauthenticated client can reach the same path when the optional guest UAM and a guest-accessible volume are enabled. The resulting eight-byte read extends beyond the shorter element's heap allocation and supplies an internal CNID filter; no confidentiality channel, write primitive, or code execution was demonstrated, while a production crash would require additional heap placement conditions. The container-type validation added for CVE-2023-42464 does not validate each element inside an accepted sl_array_t and therefore does not resolve this issue. This issue is fixed in version 4.5.2.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-p6fh-q283-9x4v](https://github.com/Netatalk/netatalk/security/advisories/GHSA-p6fh-q283-9x4v) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/7aba35c5f03bc48ca706783b5d665c241563605e](https://github.com/Netatalk/netatalk/commit/7aba35c5f03bc48ca706783b5d665c241563605e) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/commit/7e216cef54d6ec45582e714478394f85e4081980](https://github.com/Netatalk/netatalk/commit/7e216cef54d6ec45582e714478394f85e4081980) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-2](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-2) (`x_refsource_MISC`)

## [CVE-2026-49387](https://tracker.security.nixos.org/suggestions/by-id/77156) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-49387))

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Netatalk: Heap out-of-bounds read in afpd Spotlight RPC unmarshalling via unbounded element count in sl_unpack_ints() and sibling handlers**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 3.1.0 until 4.5.0, the afpd FPSpotlightRPC unmarshalling handlers in etc/afpd/spotlight_marshalling.c trust the element count encoded in the upper 32 bits of an RPC tag without comparing it with the remaining input length. An authenticated client with access to a Spotlight-enabled volume can make sl_unpack_ints, sl_unpack_date, sl_unpack_uuid, or sl_unpack_floats iterate beyond dsi->commands and read heap memory. The read values remain in internal dalloc storage and no information-disclosure channel was demonstrated, but the worker serving the attacker's session can be crashed. This issue is fixed in version 4.5.0.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-32jr-2xqg-gv48](https://github.com/Netatalk/netatalk/security/advisories/GHSA-32jr-2xqg-gv48) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/117c7679642a0b4c986ea68d51f6a7fc655527fd](https://github.com/Netatalk/netatalk/commit/117c7679642a0b4c986ea68d51f6a7fc655527fd) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0) (`x_refsource_MISC`)

## [CVE-2026-49390](https://tracker.security.nixos.org/suggestions/by-id/77024) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-49390))

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Netatalk: Missing range validation of 'server quantum' in afp.conf enables an administrator-misconfiguration denial of service**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 3.0.0 until 4.5.0, getoption_int in libatalk/util/netatalk_conf.c accepts an out-of-range server quantum value from afp.conf without applying the documented fallback to the default. An administrator can unintentionally configure a very large allocation whose failure causes AFP_PANIC at startup or a very small command buffer that disrupts DSI framing, leaving afpd unavailable until the configuration is corrected and the daemon is restarted. The option is read locally at startup and cannot be changed through the AFP protocol. This issue is fixed in version 4.5.0.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-mr8x-76wr-q995](https://github.com/Netatalk/netatalk/security/advisories/GHSA-mr8x-76wr-q995) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/06c6a4186a25375f7dbd61a2253e35e8dd1bef17](https://github.com/Netatalk/netatalk/commit/06c6a4186a25375f7dbd61a2253e35e8dd1bef17) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-0) (`x_refsource_MISC`)

## [CVE-2026-103933](https://tracker.security.nixos.org/suggestions/by-id/77165) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-103933))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Netatalk: RCE - Heap out-of-bounds write in `get_eacontent()` (AppleDouble EA backend) leading to remote code execution in `afpd`**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 2.1.0 until 4.5.2, get_eacontent in libatalk/vfs/ea_ad.c subtracts MAX_REPLY_EXTRA_BYTES from a client-controlled FPGetExtAttr MaxReplySize without rejecting values from 1 through 5, and a signed-to-unsigned comparison can then select an untrusted AppleDouble ea_size. An authenticated client on a volume configured with ea = ad can use a pre-existing malformed AppleDouble sidecar to make read copy attacker-controlled bytes beyond dsi->data + 6 into the surrounding struct DSI, including protocol callback pointers. The malformed sidecar must already exist or be created through a separate local, co-export, management, restore, or vulnerability-assisted write path, and practical code execution depends on the target architecture, structure layout, and address uncertainty; runtime command execution was demonstrated on one x86-64 build. Volumes using ea = sys, ea = none, or ea = auto when it resolves to native system xattrs do not reach this path. This issue is fixed in version 4.5.2.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-qj62-fcj5-w24x](https://github.com/Netatalk/netatalk/security/advisories/GHSA-qj62-fcj5-w24x) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/7ce1448cafe985f2f9604b0341858ec5a03cfa79](https://github.com/Netatalk/netatalk/commit/7ce1448cafe985f2f9604b0341858ec5a03cfa79) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-2](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-2) (`x_refsource_MISC`)

## [CVE-2026-62321](https://tracker.security.nixos.org/suggestions/by-id/76585) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62321))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Netatalk: afpd Spotlight RPC heap-buffer-overflow in nested sl_pack_filemeta() marshalling**
Netatalk is a Free and Open Source file server suite for Unix-like operating systems. From 3.1.0 until 4.5.1, the afpd Spotlight RPC fetchQueryResultsForContext: reply path in etc/afpd/spotlight_marshalling.c calls the top-level sl_pack function from sl_pack_filemeta on a shifted sub-buffer without passing the remaining capacity of the outer DSI reply buffer. An authenticated AFP client can request an amplified nested file-metadata tree so the nested packer applies MAX_SLQ_DAT relative to the shifted pointer and writes beyond struct DSI::data. The out-of-bounds write corrupts heap memory beyond the DSI reply buffer. This issue is fixed in version 4.5.1.

### References

- [https://github.com/Netatalk/netatalk/security/advisories/GHSA-42mm-6m68-h9g2](https://github.com/Netatalk/netatalk/security/advisories/GHSA-42mm-6m68-h9g2) (`x_refsource_CONFIRM`)
- [https://github.com/Netatalk/netatalk/commit/490327e0f59e75d6cfb34ed35053d6cc4d6eb1e3](https://github.com/Netatalk/netatalk/commit/490327e0f59e75d6cfb34ed35053d6cc4d6eb1e3) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/commit/db4d6fc004dfa8336f9143782404164e059f2328](https://github.com/Netatalk/netatalk/commit/db4d6fc004dfa8336f9143782404164e059f2328) (`x_refsource_MISC`)
- [https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1](https://github.com/Netatalk/netatalk/releases/tag/netatalk-4-5-1) (`x_refsource_MISC`)

## Affected packages

- `netatalk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netatalk+in%3Atitle))
  - 4.6.1@master
  - 4.4.3@release-26.05

## Affected package maintainers

@erichelgeson, @jcumming

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591281
