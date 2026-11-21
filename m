From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RabbitMQ: AMQP 1.0 post-body properties bypass user-ID validation and reach consumers
Date: Sat, 21 Nov 2026 13:19:49 +0000
Message-ID: <591304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591304
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3603)

## [CVE-2026-121714](https://tracker.security.nixos.org/suggestions/by-id/77041) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-121714))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:N/SC:N/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**RabbitMQ: AMQP 1.0 post-body properties bypass user-ID validation and reach consumers**
RabbitMQ is a messaging and streaming broker. In the affected revision identified by the advisory, the AMQP 1.0 server_mode parser in deps/amqp10_common/src/amqp10_binary_parser.erl stops at the first body section and preserves the remaining bytes in bare_and_footer without validating message-section order. An authenticated publisher with write permission can place a properties section carrying a forged user-id after the body, causing rabbit_access_control:check_user_id/2 to see no user-id while permissive downstream AMQP 1.0 decoders or AMQP 0-9-1 conversion through classic and quorum queues expose the forged identity. Applications that rely on RabbitMQ-validated user-id metadata can therefore accept attacker-controlled publisher attribution. Strict consumers that reject out-of-order sections are not vulnerable to identity spoofing, and the issue does not bypass broker routing or destination authorization. This issue is fixed in version 4.3.5.

### References

- [https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6588-rqcr-59pw](https://github.com/rabbitmq/rabbitmq-server/security/advisories/GHSA-6588-rqcr-59pw) (`x_refsource_CONFIRM`)
- [https://github.com/rabbitmq/rabbitmq-server/pull/17049](https://github.com/rabbitmq/rabbitmq-server/pull/17049) (`x_refsource_MISC`)
- [https://github.com/rabbitmq/rabbitmq-server/commit/918d8de2705b8a425c73f52cb2ddb14e6a1f4978](https://github.com/rabbitmq/rabbitmq-server/commit/918d8de2705b8a425c73f52cb2ddb14e6a1f4978) (`x_refsource_MISC`)
- [https://github.com/rabbitmq/rabbitmq-server/commit/c3dec83d4c0da4a589c1d179b4fff6f4965301d1](https://github.com/rabbitmq/rabbitmq-server/commit/c3dec83d4c0da4a589c1d179b4fff6f4965301d1) (`x_refsource_MISC`)
- [https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.5](https://github.com/rabbitmq/rabbitmq-server/releases/tag/v4.3.5) (`x_refsource_MISC`)

## Affected packages

- `rabbitmq-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rabbitmq-server+in%3Atitle))
  - 4.3.1@master
  - 4.2.9@release-26.05

## Affected package maintainers

@samueltardieu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591304
