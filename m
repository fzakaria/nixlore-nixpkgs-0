From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radare2: security issues < 6.2.0 (backport needed)
Date: Wed, 23 Sep 2026 13:18:29 +0000
Message-ID: <566192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566192
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2719)

## [CVE-2026-81880](https://nvd.nist.gov/vuln/detail/CVE-2026-81880)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**radare2: Uncontrolled resource consumption in radare2 PEF loader**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's Apple Preferred Executable Format loader was vulnerable because the PEF loader accepted relocSecCount values that were not bounded by the number of sections or complete relocation records in the input. The vulnerability is triggered by normal binary-format auto-detection of a small crafted Apple PEF file. The loader could perform up to 268,435,456 relocation-section iterations and repeated buffer operations after record offsets passed the end of the file. This can cause denial of service through excessive CPU consumption and prolonged processing. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-fg6f-rj8g-25pq](https://github.com/radareorg/radare2/security/advisories/GHSA-fg6f-rj8g-25pq) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/commit/87c780e29ee6251cebaab51585d14482cb7740ac](https://github.com/radareorg/radare2/commit/87c780e29ee6251cebaab51585d14482cb7740ac) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81878](https://nvd.nist.gov/vuln/detail/CVE-2026-81878)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**radare2: Integer overflow causes heap out-of-bounds write in radare2 PYC parser**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's CPython bytecode .pyc marshal parser was vulnerable because the CPython marshal readers accepted a 32-bit string length without rejecting values that overflow the size-plus-one allocation. The vulnerability is triggered by opening or inspecting a crafted .pyc file through r2 or rabin2. A length of 0xffffffff wrapped the allocation to zero before the common byte reader wrote attacker-controlled data and fill bytes beyond the heap allocation. This can cause heap memory corruption and denial of service; arbitrary code execution is possible but has not been demonstrated. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-9phv-v2w8-56j3](https://github.com/radareorg/radare2/security/advisories/GHSA-9phv-v2w8-56j3) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26222](https://github.com/radareorg/radare2/issues/26222) (`x_refsource_MISC`, `exploit`)
- [https://github.com/radareorg/radare2/pull/26177](https://github.com/radareorg/radare2/pull/26177) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/6727454b666b28c33837b219a5f91136461357c0](https://github.com/radareorg/radare2/commit/6727454b666b28c33837b219a5f91136461357c0) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81884](https://nvd.nist.gov/vuln/detail/CVE-2026-81884)

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**radare2: Heap out-of-bounds read in radare2 Mach-O LC_DATA_IN_CODE parser**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's Mach-O LC_DATA_IN_CODE parser was vulnerable because the Mach-O LC_DATA_IN_CODE parser trusted dataoff and datasize and allowed a final partial record to be processed. The vulnerability is triggered by opening a crafted Mach-O file while the non-default bin.verbose option is enabled. When datasize was not a multiple of data_in_code_entry, the last iteration read beyond the allocated buffer. This can cause a heap out-of-bounds read and possible process termination; no attacker-observable memory disclosure has been demonstrated. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-c2g2-2mc7-3x5w](https://github.com/radareorg/radare2/security/advisories/GHSA-c2g2-2mc7-3x5w) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26226](https://github.com/radareorg/radare2/issues/26226) (`x_refsource_MISC`, `exploit`)
- [https://github.com/radareorg/radare2/pull/26193](https://github.com/radareorg/radare2/pull/26193) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/a73de09fea7516f65c14917d66113316ec7e7d6e](https://github.com/radareorg/radare2/commit/a73de09fea7516f65c14917d66113316ec7e7d6e) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81885](https://nvd.nist.gov/vuln/detail/CVE-2026-81885)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**radare2: Infinite relocation-chain loop causes denial of service in radare2 NE parser**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's NE relocation fixup-chain parser was vulnerable because the NE relocation parser followed fixup chains without an active iteration limit or cycle detection. The vulnerability is triggered by opening a crafted NE executable whose in-bounds relocation entry points back to itself instead of reaching 0xffff. The parser repeatedly processed the same relocation and allocated another relocation object on each iteration. This can cause denial of service through continuous CPU and memory consumption. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-43wr-4j49-rcxj](https://github.com/radareorg/radare2/security/advisories/GHSA-43wr-4j49-rcxj) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26225](https://github.com/radareorg/radare2/issues/26225) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/pull/26192](https://github.com/radareorg/radare2/pull/26192) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/93d794caa7c2f08413106255d49546e544c1f9f0](https://github.com/radareorg/radare2/commit/93d794caa7c2f08413106255d49546e544c1f9f0) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81886](https://nvd.nist.gov/vuln/detail/CVE-2026-81886)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**radare2: Uncontrolled memory allocation in radare2 dmp64 parser**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's Windows 64-bit crash-dump dmp64 parser was vulnerable because the Windows dmp64 parser used an input-controlled physical-memory-run PageCount directly as the bound of a per-page allocation loop. The vulnerability is triggered by opening a small crafted full-memory Windows crash dump. The parser repeatedly allocated and appended page descriptors without validating the count against the dump size. This can cause denial of service through excessive memory consumption and processing time. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-3xrx-wh64-8xr8](https://github.com/radareorg/radare2/security/advisories/GHSA-3xrx-wh64-8xr8) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26224](https://github.com/radareorg/radare2/issues/26224) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/pull/26180](https://github.com/radareorg/radare2/pull/26180) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/a7519fdb4da6835c2cecd8fe248e7dd1133cf17a](https://github.com/radareorg/radare2/commit/a7519fdb4da6835c2cecd8fe248e7dd1133cf17a) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81882](https://nvd.nist.gov/vuln/detail/CVE-2026-81882)

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**radare2: Missing string termination causes heap out-of-bounds read in radare2 bplist parser**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's binary property-list Unicode parser was vulnerable because the binary-property-list Unicode parser underallocated an uninitialized UTF-8 destination and did not guarantee NUL termination. The vulnerability is triggered by running the explicit pFB or pFBj commands on untrusted binary property-list data. The json encoder treated the converted data as a nul-terminated c string and could continue reading beyond the allocation. This can cause disclosure of uninitialized or adjacent heap contents in JSON output and possible process termination. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-r5cr-f9p6-5pvj](https://github.com/radareorg/radare2/security/advisories/GHSA-r5cr-f9p6-5pvj) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26227](https://github.com/radareorg/radare2/issues/26227) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/38d82a949626dba3783f40508bb66179e631fa45](https://github.com/radareorg/radare2/commit/38d82a949626dba3783f40508bb66179e631fa45) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81883](https://nvd.nist.gov/vuln/detail/CVE-2026-81883)

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**radare2: Out-of-bounds Read at the end of string in the LUA 5.3 bytecode**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's Lua 5.3 bytecode function parser was vulnerable because the Lua 5.3 bytecode function parser read fixed function-metadata fields immediately after a function-name string without checking the remaining buffer length. The vulnerability is triggered by opening or inspecting a crafted Lua 5.3 bytecode file whose function-name string ends at the input-buffer boundary. The parser read two integers and three one-byte fields beyond the allocated input buffer. This can cause invalid parser results or process termination; no attacker-observable memory disclosure has been demonstrated. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-96m5-hvwp-674c](https://github.com/radareorg/radare2/security/advisories/GHSA-96m5-hvwp-674c) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26228](https://github.com/radareorg/radare2/issues/26228) (`x_refsource_MISC`, `exploit`)
- [https://github.com/radareorg/radare2/commit/26c2eac360033458e9d266e5e30667d1f8d642e3](https://github.com/radareorg/radare2/commit/26c2eac360033458e9d266e5e30667d1f8d642e3) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

## [CVE-2026-81881](https://nvd.nist.gov/vuln/detail/CVE-2026-81881)

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**radare2: Heap out-of-bounds read in radare2 Mach-O Swift metadata parser**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's Mach-O Swift field-metadata parser was vulnerable because a relative Swift field pointer could be lower than the field-metadata section base, making subtraction produce a negative logical index. The vulnerability is triggered by parsing Swift type and class metadata from a crafted Mach-O file. The derived index was used to read four bytes immediately before the allocated field-metadata buffer. This can cause incorrect metadata processing or process termination; no attacker-observable memory disclosure has been demonstrated. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-q4w7-225g-64j9](https://github.com/radareorg/radare2/security/advisories/GHSA-q4w7-225g-64j9) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26229](https://github.com/radareorg/radare2/issues/26229) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/1da6e782df220edf56138ef5fe4f33745b04db74](https://github.com/radareorg/radare2/commit/1da6e782df220edf56138ef5fe4f33745b04db74) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

### Additional comment
```
Needs a backport
```
## [CVE-2026-81879](https://nvd.nist.gov/vuln/detail/CVE-2026-81879)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**radare2: Heap out-of-bounds read in radare2 ELF PN_XNUM handling**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.0, radare2's ELF PN_XNUM handling was vulnerable because the ELF parser allocated the program-header array using the resolved PN_XNUM count but several consumers still iterated with the original e_phnum value of 65535. The vulnerability is triggered by processing a crafted ELF file with e_phnum = 0xffff and a much smaller resolved count in shdr[0].sh_info. Consumers iterated beyond the allocated program-header array. This can cause a heap out-of-bounds read and process termination, resulting in denial of service; memory disclosure and code execution have not been demonstrated. This issue is fixed in version 6.2.0.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-jqfq-hvcp-xh4p](https://github.com/radareorg/radare2/security/advisories/GHSA-jqfq-hvcp-xh4p) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26223](https://github.com/radareorg/radare2/issues/26223) (`x_refsource_MISC`, `exploit`)
- [https://github.com/radareorg/radare2/pull/26178](https://github.com/radareorg/radare2/pull/26178) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/9449b07579c19b6b187c1a0918fbec2cef1a036e](https://github.com/radareorg/radare2/commit/9449b07579c19b6b187c1a0918fbec2cef1a036e) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.0](https://github.com/radareorg/radare2/releases/tag/6.2.0) (`x_refsource_MISC`)

### Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @Mic92, @makefu, @arkivm, @7c6f434c, @azahi

### Additional comment
```
Needs a backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566192
