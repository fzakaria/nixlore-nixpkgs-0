From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: security issues < 2.11.0 (backport needed)
Date: Wed, 23 Sep 2026 13:20:08 +0000
Message-ID: <566194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566194
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2720)

## [CVE-2026-83600](https://nvd.nist.gov/vuln/detail/CVE-2026-83600)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Netdata: Streaming protocol chart slot guard off-by-one allows ~16 GiB allocation request, crashing parent agent**
Netdata is an open source observability tool. Prior to 2.10.4, an authenticated child agent can send an oversized CHART SLOT value that str2ull_encoded passes to pluginsd_rrdset_cache_put_to_slot in src/plugins.d/pluginsd_internals.h. The accepted slot drives reallocz to request an approximately 16 GiB chart-pointer array, and allocation failure invokes fatal and aborts the parent Netdata agent, repeatedly disabling centralized monitoring while stream access persists. This issue is fixed in version 2.10.4 and nightly build 2.10.0-782-nightly.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-3mxw-fv2x-rhc6](https://github.com/netdata/netdata/security/advisories/GHSA-3mxw-fv2x-rhc6) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/netdata/netdata/pull/22598](https://github.com/netdata/netdata/pull/22598) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/034a774f689ac01488fc261ca729ce0875819b1b](https://github.com/netdata/netdata/commit/034a774f689ac01488fc261ca729ce0875819b1b) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.10.4](https://github.com/netdata/netdata/releases/tag/v2.10.4) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

## [CVE-2026-83597](https://nvd.nist.gov/vuln/detail/CVE-2026-83597)

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Netdata: Local Privilege Escalation in Netdata Windows Agent installer via MSI Repair Execution**
Netdata is an open source observability tool. From version 2.0.0 until 2.10.4, Netdata Windows Agent MSI repair launches powershell.exe and wevtutil.exe as elevated interactive processes in the initiating user's desktop session. A low-privileged local user who triggers repair can interact with or hijack those visible process windows to execute arbitrary commands with SYSTEM privileges. This issue is fixed in stable version 2.10.4.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-jmv4-pq25-crvv](https://github.com/netdata/netdata/security/advisories/GHSA-jmv4-pq25-crvv) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/netdata/netdata/pull/22751](https://github.com/netdata/netdata/pull/22751) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/d762782697623a98b51b4e41f7fe2d12404f0662](https://github.com/netdata/netdata/commit/d762782697623a98b51b4e41f7fe2d12404f0662) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.10.4](https://github.com/netdata/netdata/releases/tag/v2.10.4) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

## [CVE-2026-83602](https://nvd.nist.gov/vuln/detail/CVE-2026-83602)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Netdata: Unauthenticated remote PUT to /api/v3/settings bypasses IP allowlist controls via HTTP_ACL_NOCHECK**
Netdata is an open source observability tool. From 2.0.0 until 2.11.0, Netdata registers /api/v3/settings in src/web/api/v3/web_api_v3.c with HTTP_ACL_NOCHECK and HTTP_ACCESS_ANONYMOUS_DATA, causing unauthenticated PUT requests handled by src/web/api/v3/api_v3_settings.c to bypass operator-configured allow dashboard from IP restrictions. A network-reachable caller can persist attacker-controlled JSON in {varlib}/settings/default.json, manipulate its version counter, and use repeated near-20 MiB writes to consume disk space, although the file does not control collection or security policy. This vulnerability is fixed in 2.11.0.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-8hjg-8hcf-fmwp](https://github.com/netdata/netdata/security/advisories/GHSA-8hjg-8hcf-fmwp) (`x_refsource_CONFIRM`)
- [https://github.com/netdata/netdata/pull/22896](https://github.com/netdata/netdata/pull/22896) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/0124f50bbcf36c23e798e2b76f021f5032ec93d4](https://github.com/netdata/netdata/commit/0124f50bbcf36c23e798e2b76f021f5032ec93d4) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.11.0](https://github.com/netdata/netdata/releases/tag/v2.11.0) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

## [CVE-2026-83598](https://nvd.nist.gov/vuln/detail/CVE-2026-83598)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Netdata: Local Privilege Escalation in Netdata Agent Windows installer via PowerShell Profile Hijack in MSI Repair**
Netdata is an open source observability tool. From rom 2.0.0 until 2.10.4, during Netdata Windows Agent MSI repair, powershell.exe runs as SYSTEM without -NoProfile and loads %USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 from the low-privileged user who initiated repair. Commands placed in that profile before repair therefore execute with SYSTEM privileges. This vulnerability is fixed in 2.10.4.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-8hxv-2mg6-ggw5](https://github.com/netdata/netdata/security/advisories/GHSA-8hxv-2mg6-ggw5) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/netdata/netdata/pull/22751](https://github.com/netdata/netdata/pull/22751) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/d762782697623a98b51b4e41f7fe2d12404f0662](https://github.com/netdata/netdata/commit/d762782697623a98b51b4e41f7fe2d12404f0662) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.10.4](https://github.com/netdata/netdata/releases/tag/v2.10.4) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

### Additional comment
```
Needs a backport
```
## [CVE-2026-83599](https://nvd.nist.gov/vuln/detail/CVE-2026-83599)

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

**Netdata: WebSocket Decompression Bomb**
Netdata is an open source observability tool. Prior to 2.11.0, Netdata's unauthenticated WebSocket server negotiates permessage-deflate before authentication, and src/web/websocket/websocket-compression.c allows websocket_client_decompress_message() to grow decompressed output toward WS_MAX_DECOMPRESSED_SIZE without enforcing a compressed-to-decompressed ratio. Small highly compressed frames can therefore cause large server-side allocations, and repeated concurrent connections can exhaust memory and terminate monitoring. This vulnerability is fixed in 2.11.0.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-c8p4-cg3j-f4h2](https://github.com/netdata/netdata/security/advisories/GHSA-c8p4-cg3j-f4h2) (`x_refsource_CONFIRM`)
- [https://github.com/netdata/netdata/pull/22828](https://github.com/netdata/netdata/pull/22828) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/e3811f7ee6e9fdfc4cbcb9929cab3f5d71d722d7](https://github.com/netdata/netdata/commit/e3811f7ee6e9fdfc4cbcb9929cab3f5d71d722d7) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.11.0](https://github.com/netdata/netdata/releases/tag/v2.11.0) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

### Additional comment
```
Needs a backport
```
## [CVE-2026-83601](https://nvd.nist.gov/vuln/detail/CVE-2026-83601)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Netdata: Streaming protocol dimension slot has no upper-bound guard, allowing integer overflow and out-of-bounds write**
Netdata is an open source observability tool. Prior to 2.10.4, an authenticated child agent can send an oversized DIMENSION SLOT value that str2ull_encoded passes to pluginsd_rrddim_put_to_slot in src/plugins.d/pluginsd_internals.h without an upper bound. prd_array_create in src/database/rrdset-pluginsd-array.h can then wrap the size_t allocation calculation while retaining the original large array size, causing the subsequent initialization loop to write beyond the undersized heap allocation and crash the parent agent. This issue is fixed in version 2.10.4 and nightly build 2.10.0-782-nightly.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-3qh4-842w-fvrm](https://github.com/netdata/netdata/security/advisories/GHSA-3qh4-842w-fvrm) (`x_refsource_CONFIRM`)
- [https://github.com/netdata/netdata/pull/22598](https://github.com/netdata/netdata/pull/22598) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/034a774f689ac01488fc261ca729ce0875819b1b](https://github.com/netdata/netdata/commit/034a774f689ac01488fc261ca729ce0875819b1b) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.10.4](https://github.com/netdata/netdata/releases/tag/v2.10.4) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

## [CVE-2026-83603](https://nvd.nist.gov/vuln/detail/CVE-2026-83603)

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Netdata: Local Root via ndsudo Arbitrary socket_path → fail2ban-client Pickle RCE**
Netdata is an open source observability tool. Prior to 2.10.4, the setuid-root ndsudo helper command fail2ban-client-status-socket in src/collectors/utils/ndsudo.c accepts a caller-controlled --socket_path from the low-privileged netdata service account. The account can direct root fail2ban-client to a malicious UNIX socket, and fail2ban/client/csocket.py CSocket.receive() passes the returned data to pickle.loads(), allowing attacker-controlled code to execute as root on systems with fail2ban-client installed. This issue is fixed in version 2.10.4 and nightly build 2.10.0-782-nightly.

### References

- [https://github.com/netdata/netdata/security/advisories/GHSA-qwh9-pq27-993w](https://github.com/netdata/netdata/security/advisories/GHSA-qwh9-pq27-993w) (`x_refsource_CONFIRM`)
- [https://github.com/netdata/netdata/pull/22745](https://github.com/netdata/netdata/pull/22745) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/commit/9bced8d46464bd0fe01b0b5f8c63c4ac24e9b060](https://github.com/netdata/netdata/commit/9bced8d46464bd0fe01b0b5f8c63c4ac24e9b060) (`x_refsource_MISC`)
- [https://github.com/netdata/netdata/releases/tag/v2.10.4](https://github.com/netdata/netdata/releases/tag/v2.10.4) (`x_refsource_MISC`)

### Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @rhoriguchi, @mkg20001

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566194
