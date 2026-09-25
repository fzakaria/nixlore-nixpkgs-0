From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discourse: security issues < 2026.7.2
Date: Fri, 25 Sep 2026 09:29:47 +0000
Message-ID: <566776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566776
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2746)

## [CVE-2026-91122](https://nvd.nist.gov/vuln/detail/CVE-2026-91122)

**8.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Discourse: Chat MessageBus delivers read-restricted messages to unauthorized users**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, the video placeholder component allowed crafted HTML to cause an attribute breakout and inject an attacker-controlled event handler. An authenticated user with default trust-level posting privileges could store the crafted placeholder in a post. When another user opened the post and clicked the video play overlay, the handler could execute arbitrary JavaScript in the viewer's session. Default Content Security Policy settings block inline event handlers, but instances with CSP disabled or relaxed could allow the script to read page content and make authenticated requests as the viewer. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-8m44-f6g9-7cg7](https://github.com/discourse/discourse/security/advisories/GHSA-8m44-f6g9-7cg7) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/05d92b8749f68d2626cbe65ec7adde7562a0283d](https://github.com/discourse/discourse/commit/05d92b8749f68d2626cbe65ec7adde7562a0283d) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/5674b3e6594825c28d2678e55057fd6802f11031](https://github.com/discourse/discourse/commit/5674b3e6594825c28d2678e55057fd6802f11031) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/c3993e318e172389be5c98455177876f1dd87dda](https://github.com/discourse/discourse/commit/c3993e318e172389be5c98455177876f1dd87dda) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/d7126af3264b672d2201d84c18a37cb8627424a8](https://github.com/discourse/discourse/commit/d7126af3264b672d2201d84c18a37cb8627424a8) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-91121](https://nvd.nist.gov/vuln/detail/CVE-2026-91121)

**5.0 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Chat upload filenames rendered as raw HTML in excerpts**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, attacker-controlled upload filenames used in chat message excerpts were rendered as unescaped HTML. A user able to upload a file and send chat content could place markup in a filename that was then interpreted by chat channel lists, chat summary emails, pinned message bars, reply previews, thread previews, and other excerpt renderers. The issue allowed trusted-HTML injection that altered rendered excerpt content, but JavaScript execution was not demonstrated with default Content Security Policy settings. The advisory states that no confidentiality, integrity, or availability impact was identified, while its structured scoring metadata separately assigns low integrity impact. Sites that disable or relax the default CSP have increased exposure. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-34rh-wjfv-65gq](https://github.com/discourse/discourse/security/advisories/GHSA-34rh-wjfv-65gq) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/24cd7cc4c868f20e6037d67d801d60c3e289b278](https://github.com/discourse/discourse/commit/24cd7cc4c868f20e6037d67d801d60c3e289b278) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/6e7a181909c34a059d2b0a6291335a363205b787](https://github.com/discourse/discourse/commit/6e7a181909c34a059d2b0a6291335a363205b787) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/9d6f5e64a1cb68e8208520e4209b361e14f7394b](https://github.com/discourse/discourse/commit/9d6f5e64a1cb68e8208520e4209b361e14f7394b) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/af197941f7613a3845cba21d217641c77c8ef836](https://github.com/discourse/discourse/commit/af197941f7613a3845cba21d217641c77c8ef836) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-91123](https://nvd.nist.gov/vuln/detail/CVE-2026-91123)

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Reject literal backslash path separators in iframe src traversal guard**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, the iframe src traversal guard did not treat literal backslashes as path separators after decoded dot segments. A crafted source could therefore pass an allowed_iframes subpath check while browser URL normalization moved the iframe outside the intended allowed path. The resulting iframe could load content from a location that the administrator did not allow. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-6pwj-wgg8-4rjc](https://github.com/discourse/discourse/security/advisories/GHSA-6pwj-wgg8-4rjc) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/042d7b159beda4f74d23e245e8b2e396d9ff8318](https://github.com/discourse/discourse/commit/042d7b159beda4f74d23e245e8b2e396d9ff8318) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/097ce5600a2d74d9c68e57974597ab2684bd2a24](https://github.com/discourse/discourse/commit/097ce5600a2d74d9c68e57974597ab2684bd2a24) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/0b5a27e689925edce9ba9b14110022435d2b94be](https://github.com/discourse/discourse/commit/0b5a27e689925edce9ba9b14110022435d2b94be) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/142f5155ad8e56ddb8012c4e70c69a03dedc0579](https://github.com/discourse/discourse/commit/142f5155ad8e56ddb8012c4e70c69a03dedc0579) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-91134](https://nvd.nist.gov/vuln/detail/CVE-2026-91134)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Block post iframes whose encoded userinfo bypasses the allowed_iframes allowlist**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, the Discourse post sanitizer allowed a stored cross-origin iframe to bypass the allowed_iframes prefix policy when the iframe src contained encoded userinfo. The sanitizer validated a decoded form differently from the stored iframe src, allowing the browser to interpret an attacker-controlled host while the allowlist check accepted the encoded URL as an allowed prefix. An authenticated user with posting privileges could persist the iframe in a post and cause attacker-controlled cross-origin content to be rendered. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-54vw-chv3-wjpv](https://github.com/discourse/discourse/security/advisories/GHSA-54vw-chv3-wjpv) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/0a8015e6c7a5079981843721494d30c9a91f5415](https://github.com/discourse/discourse/commit/0a8015e6c7a5079981843721494d30c9a91f5415) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/1304b0c04f87534053b0d574ae5a9b9ba13dd590](https://github.com/discourse/discourse/commit/1304b0c04f87534053b0d574ae5a9b9ba13dd590) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/bac7dd1201911851462483271b4567246fa1309d](https://github.com/discourse/discourse/commit/bac7dd1201911851462483271b4567246fa1309d) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/fed3a58c48412ce7207b72a4629ddbc44482cd64](https://github.com/discourse/discourse/commit/fed3a58c48412ce7207b72a4629ddbc44482cd64) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-91120](https://nvd.nist.gov/vuln/detail/CVE-2026-91120)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Stored HTML injection in video notification emails**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, provider-controlled video titles in lazy video embeds could be reparsed as HTML when Discourse generated notification emails or chat summaries. A user with standard posting privileges could create a post for an enabled YouTube, Vimeo, or TikTok provider whose title contained markup, and the email and chat-summary rendering path would place that markup into the output instead of treating it solely as text. Recipients using HTML-capable email clients could see injected content, potentially including event handlers, but the issue did not directly expose a Discourse browser session or affect the forum page itself. Lazy video embeds must be enabled, which is the default configuration. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-h7cg-2vww-m45c](https://github.com/discourse/discourse/security/advisories/GHSA-h7cg-2vww-m45c) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/6bf1cdcb3ae1aa146e1fd953a62046bf4a1f143f](https://github.com/discourse/discourse/commit/6bf1cdcb3ae1aa146e1fd953a62046bf4a1f143f) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/8338919df4ecbd0fb85314b762772cc033b764e3](https://github.com/discourse/discourse/commit/8338919df4ecbd0fb85314b762772cc033b764e3) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/e7de8285203a2edf85beff3b951e66aeb7e5dc76](https://github.com/discourse/discourse/commit/e7de8285203a2edf85beff3b951e66aeb7e5dc76) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/ed8b47df80bcc9f0bd70773fc399c9386f9d52dd](https://github.com/discourse/discourse/commit/ed8b47df80bcc9f0bd70773fc399c9386f9d52dd) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @leona-ya, @talyz

## [CVE-2026-91119](https://nvd.nist.gov/vuln/detail/CVE-2026-91119)

**6.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Encode action_code_who in mention URLs**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, the topic small-action and nested-activity-log components interpolated the free-form action_code_who value into mention-link href attributes without URL encoding. A quote-bearing display name could terminate the intended URL attribute and inject attacker-controlled elements into the trusted rendered markup. Although the visible mention text was escaped, the unencoded path component allowed stored HTML injection when another user viewed the affected topic action or activity log. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-pv3p-p3m9-v8v3](https://github.com/discourse/discourse/security/advisories/GHSA-pv3p-p3m9-v8v3) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/20dbf112760eb1d6a58f2e49aeef7546898b6f1c](https://github.com/discourse/discourse/commit/20dbf112760eb1d6a58f2e49aeef7546898b6f1c) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/66653c484cfb91bc346f9a326f6945387f17b035](https://github.com/discourse/discourse/commit/66653c484cfb91bc346f9a326f6945387f17b035) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/77a81c7a3a7ff9e94b355e32b8f379f2d389e05a](https://github.com/discourse/discourse/commit/77a81c7a3a7ff9e94b355e32b8f379f2d389e05a) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/c4748f651d9d2f3a6dd3106a4d5564536c645168](https://github.com/discourse/discourse/commit/c4748f651d9d2f3a6dd3106a4d5564536c645168) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @leona-ya, @talyz

## [CVE-2026-91133](https://nvd.nist.gov/vuln/detail/CVE-2026-91133)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Discourse: Escape LIKE metacharacters in upload paths to prevent disclosure**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, authenticated users could supply unescaped SQL LIKE metacharacters to upload-resolution patterns, causing wildcard input to select unrelated upload records instead of matching a literal identifier. The affected upload metadata, URL-lookup, and cooked-video-placeholder paths could resolve uploads the user was not authorized to access. This allowed disclosure of restricted metadata, including original filenames and secure-upload paths, without modifying the upload records. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-8hxh-573g-52gx](https://github.com/discourse/discourse/security/advisories/GHSA-8hxh-573g-52gx) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/113c34d433d564bc69642649d501251a7e820b52](https://github.com/discourse/discourse/commit/113c34d433d564bc69642649d501251a7e820b52) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/20c48bef712ee3edd4f7af58ca1123cb0c16ef6f](https://github.com/discourse/discourse/commit/20c48bef712ee3edd4f7af58ca1123cb0c16ef6f) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/a04cab107a9f57939456181c4b082d0a34ec39bd](https://github.com/discourse/discourse/commit/a04cab107a9f57939456181c4b082d0a34ec39bd) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/cb3ca8420fcc7aba334effd011cf41943a336fa6](https://github.com/discourse/discourse/commit/cb3ca8420fcc7aba334effd011cf41943a336fa6) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @talyz, @leona-ya

## [CVE-2026-91132](https://nvd.nist.gov/vuln/detail/CVE-2026-91132)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Discourse: Wildcard iframe origin allowlist bypass via authority separators**
Discourse is an open-source discussion platform. Prior to 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0, sites using wildcard patterns in the allowed_iframes setting could accept a crafted iframe URL whose allowlisted suffix appeared after a URL authority separator. The wildcard origin check matched the allowed domain text, while browser URL parsing selected a different attacker-controlled origin. A user with posting privileges could exploit the flaw through a post or a Onebox oEmbed response and cause an attacker-controlled iframe to be rendered independently of the allowlisted domain. Successful exploitation requires a site-configured wildcard iframe pattern and the ability to create a post or trigger an oEmbed request for an attacker-controlled URL. This issue is fixed in versions 2026.1.8, 2026.6.3, 2026.7.2, and 2026.8.0.

### References

- [https://github.com/discourse/discourse/security/advisories/GHSA-4q3q-hph3-3rvp](https://github.com/discourse/discourse/security/advisories/GHSA-4q3q-hph3-3rvp) (`x_refsource_CONFIRM`)
- [https://github.com/discourse/discourse/pull/42882](https://github.com/discourse/discourse/pull/42882) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/80968704c1acb1d2ea2c6011dbf6c02ff13238e5](https://github.com/discourse/discourse/commit/80968704c1acb1d2ea2c6011dbf6c02ff13238e5) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/d5ae0940707f95da5bc4562f7b544243e3103f8a](https://github.com/discourse/discourse/commit/d5ae0940707f95da5bc4562f7b544243e3103f8a) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/d88e02ceb2eede4d8b851d9fe8aef753f3aa40b9](https://github.com/discourse/discourse/commit/d88e02ceb2eede4d8b851d9fe8aef753f3aa40b9) (`x_refsource_MISC`)
- [https://github.com/discourse/discourse/commit/db8064f2a2a2a3feb3308a1c932ac61d950c9e56](https://github.com/discourse/discourse/commit/db8064f2a2a2a3feb3308a1c932ac61d950c9e56) (`x_refsource_MISC`)

### Affected packages

- `discourse` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourse+in%3Atitle+-%3E+in%3Atitle))
- `discourseAllPlugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+discourseAllPlugins+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @leona-ya, @talyz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566776
