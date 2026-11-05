From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing origin validation for the externalbrowser authenticator callback in multiple Snowflake client drivers
Date: Thu, 05 Nov 2026 18:38:55 +0000
Message-ID: <583731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583731
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3356)

## [CVE-2026-114456](https://tracker.security.nixos.org/suggestions/by-id/66389) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114456))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Missing origin validation for the externalbrowser authenticator callback in multiple Snowflake client drivers**
Multiple Snowflake client drivers implementing the `authenticator=externalbrowser` single sign-on flow could have allowed an attacker to interfere with a user's login attempt through weaknesses in the local loopback callback listener used to receive the identity provider's response. The listener reflected an arbitrary request's Origin header into its CORS response headers and accepted the first token-bearing request it received during the login window without verifying a CSRF state value bound to that specific login attempt. An attacker able to reach the listener during an active login might have leveraged this to submit a forged callback response, causing the authentication attempt to fail. The fix is available in Snowflake Connector for Python 4.8.0, Snowflake Go Driver v2.3.0, Snowflake JDBC Driver 4.4.0 (including the snowflake-jdbc-fips and snowflake-jdbc-thin artifacts), Snowflake Node.js Driver 3.4.0, Snowflake Connector for .NET 6.3.0, Snowflake ODBC Driver 4.0.0, Snowflake PHP PDO Driver 4.3.0, and libsnowflakeclient 2.11.1. Go v1 users must migrate to the latest major version of the module. Users must manually upgrade.

### References

- [Snowflake Connector for Python Release Notes](https://github.com/snowflakedb/snowflake-connector-python/releases/tag/v4.8.0)
- [Snowflake Go Driver Release Notes](https://docs.snowflake.com/en/release-notes/clients-drivers/golang-2026#version-230-sep-30-2026)
- [Snowflake JDBC Driver Release Notes](https://docs.snowflake.com/en/release-notes/clients-drivers/jdbc-2026#version-440-sep-30-2026)
- [Snowflake Node.js Driver Release Notes](https://docs.snowflake.com/en/release-notes/clients-drivers/nodejs-2026#version-340-september-30-2026)
- [Snowflake Connector for .NET Release Notes](https://docs.snowflake.com/en/release-notes/clients-drivers/dotnet-2026#version-630-september-30-2026)
- [Snowflake ODBC Driver Release Notes](https://docs.snowflake.com/en/release-notes/clients-drivers/odbc-2026#version-400-sep-30-2026)
- [Snowflake PHP PDO Driver Release Notes](https://docs.snowflake.com/en/release-notes/clients-drivers/php-pdo-2026#version-430-oct-1-2026)
- [Snowflake Libsnowflakeclient Release Notes](https://github.com/snowflakedb/libsnowflakeclient/releases/tag/v2.11.1)

## Affected packages

- `python313Packages.snowflake-connector-python` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.snowflake-connector-python+in%3Atitle))
  - 4.3.0@master
  - 4.3.0@release-26.05
- `python314Packages.snowflake-connector-python` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.snowflake-connector-python+in%3Atitle))
  - 4.3.0@master

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583731
