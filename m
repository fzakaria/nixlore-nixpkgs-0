From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.mail-parser: security issues < 4.6.2
Date: Thu, 19 Nov 2026 10:47:47 +0000
Message-ID: <590340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590340
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3511)

## [CVE-2026-129295](https://tracker.security.nixos.org/suggestions/by-id/73178) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129295))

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

**mail-parser is vulnerable to polynomial ReDoS in email header parsing**
mail-parser is a tool that parses emails by enhancing the Python standard library and extracting message details into a comprehensive object. From 4.2.0 until 4.6.1, attacker-controlled email headers can cause polynomial regular-expression backtracking during ordinary parse_from_string(), parse_from_bytes(), or parse_from_file() calls. In src/mailparser/utils.py, get_addresses() invokes the _ADDR_FALLBACK_RE fallback when strict address parsing yields no usable address, and overlapping quantifiers rescan padded address headers quadratically or cubically. In src/mailparser/const.py, parse_received() applies _CLAUSE_SPLITTER to uncollapsed whitespace in a Received header, causing quadratic backtracking when a whitespace run is not followed by a clause keyword. A small, well-formed message can keep mail gateway, ticketing, quarantine, or archival parsing workers busy for extended periods. This issue is fixed in version 4.6.1.

### References

- [https://github.com/SpamScope/mail-parser/security/advisories/GHSA-r7w7-vpq8-c5vv](https://github.com/SpamScope/mail-parser/security/advisories/GHSA-r7w7-vpq8-c5vv) (`x_refsource_CONFIRM`)
- [https://github.com/SpamScope/mail-parser/pull/166](https://github.com/SpamScope/mail-parser/pull/166) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/037293158cb291caa96635a54449243d32cd4d96](https://github.com/SpamScope/mail-parser/commit/037293158cb291caa96635a54449243d32cd4d96) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/5aab122f0d763991604d2c2bcc807c6bf2489464](https://github.com/SpamScope/mail-parser/commit/5aab122f0d763991604d2c2bcc807c6bf2489464) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/85e53f820d78ae7c955dafbbcd0e20989a735c2c](https://github.com/SpamScope/mail-parser/commit/85e53f820d78ae7c955dafbbcd0e20989a735c2c) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/releases/tag/4.6.1](https://github.com/SpamScope/mail-parser/releases/tag/4.6.1) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## [CVE-2026-129300](https://tracker.security.nixos.org/suggestions/by-id/73366) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129300))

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

**mail-parser: Uncaught `OverflowError` / `OSError` on an out-of-range `Received` date**
mail-parser is a tool that parses emails by enhancing the Python standard library and extracting message details into a comprehensive object. From 3.7.0 until 4.6.3, receiveds_format() in src/mailparser/utils.py catches only TypeError and ValueError while converting the trailing date of an attacker-controlled Received header. An out-of-range year can cause calendar.timegm() to raise OverflowError, and a sufficiently large timezone offset can cause datetime.fromtimestamp() to raise OSError. These exceptions are outside the MailParserError hierarchy, so one crafted header can abort the entire message parse through every parse_from_* entry point and may drop a queued batch. This issue is fixed in version 4.6.3.

### References

- [https://github.com/SpamScope/mail-parser/security/advisories/GHSA-xhrq-2mqv-q8wx](https://github.com/SpamScope/mail-parser/security/advisories/GHSA-xhrq-2mqv-q8wx) (`x_refsource_CONFIRM`)
- [https://github.com/SpamScope/mail-parser/pull/171](https://github.com/SpamScope/mail-parser/pull/171) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/d69f6f9b6ad0bf74d731b373bbdeabb462c32b26](https://github.com/SpamScope/mail-parser/commit/d69f6f9b6ad0bf74d731b373bbdeabb462c32b26) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/e1d9fe6778045d6e2c44406bc8822e3464c1097f](https://github.com/SpamScope/mail-parser/commit/e1d9fe6778045d6e2c44406bc8822e3464c1097f) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/releases/tag/4.6.3](https://github.com/SpamScope/mail-parser/releases/tag/4.6.3) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## [CVE-2026-129299](https://tracker.security.nixos.org/suggestions/by-id/73121) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129299))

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

**mail-parser: Uncaught exceptions and silent header loss in mail-parser on attacker-controlled input**
mail-parser is a tool that parses emails by enhancing the Python standard library and extracting message details into a comprehensive object. Prior to 4.6.2, multiple message-processing behaviors can raise exceptions or silently lose content. Headers colliding with methods such as Parse, Message, and Write_Attachments can place bound method objects into parsed output and raise TypeError when a caller requests JSON serialization such as mail_json. When byte input is parsed through parse_from_bytes(), an 8-bit header value returned as email.header.Header can likewise raise TypeError when an X_raw accessor passes the value to json.dumps; both exceptions are outside the MailParserError hierarchy. Separately, rewritten names such as Subject_json and X_Spam_Flag can be substituted or disappear from mail, headers, and JSON output while has_defects remains false, and a headerless message can be treated as falsy before parser state is initialized, causing body and attachment properties to return empty values without an error signal. These behaviors can abort message processing or hide malicious indicators from downstream scanners. This issue is fixed in version 4.6.2.

### References

- [https://github.com/SpamScope/mail-parser/security/advisories/GHSA-24mq-4vc6-2prf](https://github.com/SpamScope/mail-parser/security/advisories/GHSA-24mq-4vc6-2prf) (`x_refsource_CONFIRM`)
- [https://github.com/SpamScope/mail-parser/pull/167](https://github.com/SpamScope/mail-parser/pull/167) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/ce3cf3559db1ff806bda598b378de9f8c2a5be96](https://github.com/SpamScope/mail-parser/commit/ce3cf3559db1ff806bda598b378de9f8c2a5be96) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/releases/tag/4.6.2](https://github.com/SpamScope/mail-parser/releases/tag/4.6.2) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## [CVE-2026-129301](https://tracker.security.nixos.org/suggestions/by-id/73337) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129301))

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

**mail-parser: One hostile attachment aborts `write_attachments()` and silently drops the rest of the batch**
mail-parser is a tool that parses emails by enhancing the Python standard library and extracting message details into a comprehensive object. From 4.6.0 until 4.6.3, write_attachments() calls _safe_attachment_filename() and write_sample() without isolating failures for individual attacker-controlled MIME parts. An RFC 2231 filename containing a NUL, a basename exceeding NAME_MAX, or an undecodable base64 payload can raise ValueError, OSError, or binascii.Error and abort the entire save loop. Later attachments remain unwritten; when a caller catches only MailParserError, the failure is not surfaced through the expected library-exception path. If a downstream scanner or sandbox reads only the extraction directory, a payload after the crafted part can be missed even though it remains in the delivered message, and the aborted batch also causes availability loss. This issue is fixed in version 4.6.3.

### References

- [https://github.com/SpamScope/mail-parser/security/advisories/GHSA-8cgq-x343-p74c](https://github.com/SpamScope/mail-parser/security/advisories/GHSA-8cgq-x343-p74c) (`x_refsource_CONFIRM`)
- [https://github.com/SpamScope/mail-parser/pull/171](https://github.com/SpamScope/mail-parser/pull/171) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/11b894a0b8b3f11055a99caff118206138d1daba](https://github.com/SpamScope/mail-parser/commit/11b894a0b8b3f11055a99caff118206138d1daba) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/commit/e1d9fe6778045d6e2c44406bc8822e3464c1097f](https://github.com/SpamScope/mail-parser/commit/e1d9fe6778045d6e2c44406bc8822e3464c1097f) (`x_refsource_MISC`)
- [https://github.com/SpamScope/mail-parser/releases/tag/4.6.3](https://github.com/SpamScope/mail-parser/releases/tag/4.6.3) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## Affected packages

- `python313Packages.mail-parser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.mail-parser+in%3Atitle))
  - 4.10.0@master
  - 4.1.4@release-26.05
- `python314Packages.mail-parser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.mail-parser+in%3Atitle))
  - 4.10.0@master
  - 4.1.4@release-26.05

## Affected package maintainers

@PsyanticY

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590340
