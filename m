From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: h2o: security issues before June 4
Date: Tue, 21 Jul 2026 10:54:52 +0000
Message-ID: <544146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544146
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2195)

## [CVE-2026-44452](https://nvd.nist.gov/vuln/detail/CVE-2026-44452)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**h2o is vulnerable to heap overrun**
h2o is an HTTP server with support for HTTP/1.x, HTTP/2 and HTTP/3. Prior to commit 8dc37cb, when h2o receives a ClientHello message over TLS or QUIC and it contains a zero-length SNI extension, the h2o server runs over the zero-length hostname while trying to copy the hostname, assuming that it is NULL-terminated. This is a potential denial-of-service attack vector in sense that it might trigger segmentation violation. This issue has been fixed by commit 8dc37cb.

### References

- [https://github.com/h2o/h2o/security/advisories/GHSA-w68q-rqwx-7wvq](https://github.com/h2o/h2o/security/advisories/GHSA-w68q-rqwx-7wvq) (`x_refsource_CONFIRM`)
- [https://github.com/h2o/h2o/commit/8dc37cb1e6171f7f772667618ea440696fed82c3](https://github.com/h2o/h2o/commit/8dc37cb1e6171f7f772667618ea440696fed82c3) (`x_refsource_MISC`)

### Affected packages

- `h2o` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+h2o+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0-rolling-2026-05-15@nixos-26.05
  - 2.3.0-rolling-2026-06-25@nixos-unstable
Affected package maintainers: cc @toastal, @thoughtpolice

## [CVE-2026-44453](https://nvd.nist.gov/vuln/detail/CVE-2026-44453)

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

**h2o is vulnerable to musl libc stack overflow**
h2o is an HTTP server with support for HTTP/1.x, HTTP/2 and HTTP/3. Prior to commit 6b5370d, h2o is vulnerable to a Denial of Service attack when calling alloca under certain conditions. When serving static files, h2o builds the file path on stack, by calling alloca. The maximum size of the memory allocated using alloca can be as huge as ~600KB, which exceeds the default pthread stack size used by musl libc (128KB). If the amount of memory allocated by alloca exceeds the stack size, the h2o server crashes with a segmentation fault, while it tries to touch the guard page. This issue has been fixed by commit 6b5370d.

### References

- [https://github.com/h2o/h2o/security/advisories/GHSA-rf9v-m59p-mq84](https://github.com/h2o/h2o/security/advisories/GHSA-rf9v-m59p-mq84) (`x_refsource_CONFIRM`)
- [https://github.com/h2o/h2o/commit/6b5370d9d09fcf83aa7620ddf77de1954a192181](https://github.com/h2o/h2o/commit/6b5370d9d09fcf83aa7620ddf77de1954a192181) (`x_refsource_MISC`)

### Affected packages

- `h2o` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+h2o+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0-rolling-2026-05-15@nixos-26.05
  - 2.3.0-rolling-2026-06-25@nixos-unstable
Affected package maintainers: cc @toastal, @thoughtpolice

## [CVE-2026-54340](https://nvd.nist.gov/vuln/detail/CVE-2026-54340)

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

**h2o has HTTP/2 state amplification**
h2o is an HTTP server with support for HTTP/1.x, HTTP/2 and HTTP/3. Prior to commit 9265bdd, there is an HTTP/2 state amplification issue that combines HPACK decompression amplification with Slowloris-style stream stalling. Amplified decoded header state can be retained by stalled HTTP/2 streams, and depending on the configuration, additional limits are needed to bound decoded header state and prevent attack. This issue has been fixed by commit 9265bdd.

### References

- [https://github.com/h2o/h2o/security/advisories/GHSA-qcrr-wrhc-pgq9](https://github.com/h2o/h2o/security/advisories/GHSA-qcrr-wrhc-pgq9) (`x_refsource_CONFIRM`)
- [https://github.com/h2o/h2o/commit/9265bdd9a996ed992681055e3996baf3e09d2063](https://github.com/h2o/h2o/commit/9265bdd9a996ed992681055e3996baf3e09d2063) (`x_refsource_MISC`)

### Affected packages

- `h2o` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+h2o+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0-rolling-2026-05-15@nixos-26.05
  - 2.3.0-rolling-2026-06-25@nixos-unstable
Affected package maintainers: cc @toastal, @thoughtpolice

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544146
