From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upsmon: remote OS command injection (RCE) via attacker-controlled ups.alarm in NOTIFYCMD execution
Date: Wed, 04 Nov 2026 08:16:50 +0000
Message-ID: <583065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583065
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3317)

## [CVE-2026-54161](https://tracker.security.nixos.org/suggestions/by-id/65365) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-54161))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**upsmon: remote OS command injection (RCE) via attacker-controlled ups.alarm in NOTIFYCMD execution**
Network UPS Tools is a collection of programs which provide a common interface for monitoring and administering UPS, PDU and SCD hardware. From 2.8.3 to 2.8.5, upsmon in clients/upsmon.c inserts the server-supplied ups.alarm value into shell commands executed by notify(), async_notify(), and wall(). When a monitored device reports an ALARM state and an operator has configured NOTIFYCMD with EXEC in NOTIFYFLAG ALARM, shell metacharacters in the alarm text are evaluated on POSIX or Windows and can execute arbitrary operating-system commands as the upsmon account, which is commonly root. An attacker can control the value through a malicious or compromised upsd, a man-in-the-middle on a plaintext upsd to upsmon connection, or a compromised UPS device whose driver supplies the alarm upstream of upsd; TLS between upsd and upsmon does not mitigate the compromised-device path. This vulnerability is fixed in 2.8.6.

### References

- [https://github.com/networkupstools/nut/security/advisories/GHSA-mjgp-j4gm-6qg5](https://github.com/networkupstools/nut/security/advisories/GHSA-mjgp-j4gm-6qg5) (`x_refsource_CONFIRM`)
- [https://github.com/networkupstools/nut/pull/3499](https://github.com/networkupstools/nut/pull/3499) (`x_refsource_MISC`)
- [https://github.com/networkupstools/nut/commit/98e073d4cc31f9c73e2fa0c2677540487d902fe7](https://github.com/networkupstools/nut/commit/98e073d4cc31f9c73e2fa0c2677540487d902fe7) (`x_refsource_MISC`)
- [https://github.com/networkupstools/nut/commit/dffba911504866695be698bb5ec49eac40d0f66a](https://github.com/networkupstools/nut/commit/dffba911504866695be698bb5ec49eac40d0f66a) (`x_refsource_MISC`)
- [https://github.com/networkupstools/nut/commit/ecf98e7542e4ae2b62b211622ee26989274b2220](https://github.com/networkupstools/nut/commit/ecf98e7542e4ae2b62b211622ee26989274b2220) (`x_refsource_MISC`)
- http://www.openwall.com/lists/oss-security/2026/07/01/10

## Affected packages

- `nut` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nut+in%3Atitle+-%3E+in%3Atitle))
  - 2.8.4@master
  - 2.8.4@release-26.05

## Affected package maintainers

@nbp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583065
