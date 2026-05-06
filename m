From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_ProFTPD_through_1.3.9a_before_7666224,_a_SQL_injection_vulne?= =?utf-8?q?rability_=E2=80=A6?=
Date: Wed, 06 May 2026 07:50:37 +0000
Message-ID: <517196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517196
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44331](https://nvd.nist.gov/vuln/detail/CVE-2026-44331)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1407)
- affected package maintainers: cc @osnyx, @leona-ya

## Description

In ProFTPD through 1.3.9a before 7666224, a SQL injection vulnerability in sqltab_fetch_clients_cb() in contrib/mod_wrap2_sql.c allows a remote attacker to inject arbitrary SQL commands via a crafted domain name that is accessed in a reverse DNS lookup. When "UseReverseDNS on" is enabled, the attacker-supplied hostname is passed unescaped into SQL queries. The character restrictions of DNS names may affect exploitability.

## References

- https://github.com/proftpd/proftpd/issues/2057
- https://github.com/proftpd/proftpd/commit/766622456440fbca33abd7927c523673a11d1ed1

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `proftpd` (1.3.9a@nixos-25.11, 1.3.9a@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517196
