From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rabbitmq-c: security issues < 0.16.0
Date: Fri, 18 Sep 2026 09:06:33 +0000
Message-ID: <564494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564494
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2632)

## [CVE-2026-44236](https://nvd.nist.gov/vuln/detail/CVE-2026-44236)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**rabbitmq-c: Heap buffer overflow in AMQP login handshake via undersized connection.tune.frame_max**
rabbitmq-c is a C-language AMQP client library for RabbitMQ. Prior to 0.16.0, a malicious AMQP server can send an undersized connection.tune.frame_max value during amqp_login(), and rabbitmq-c accepts the value in amqp_login_inner() in librabbitmq/amqp_socket.c. amqp_tune_connection() in librabbitmq/amqp_connection.c uses frame_max to reallocate the outbound buffer without enforcing AMQP_FRAME_MIN_SIZE. Immediate serialization of connection.tune-ok through amqp_frame_to_bytes() writes beyond the undersized heap allocation, causing memory corruption and likely denial of service. An on-path attacker can also trigger the flaw against plaintext AMQP traffic. Code execution is theoretically possible but was not demonstrated. This issue is fixed in version 0.16.0.

### References

- [https://github.com/alanxz/rabbitmq-c/security/advisories/GHSA-jh48-qjf5-fx5v](https://github.com/alanxz/rabbitmq-c/security/advisories/GHSA-jh48-qjf5-fx5v) (`x_refsource_CONFIRM`)
- [https://github.com/alanxz/rabbitmq-c/pull/879](https://github.com/alanxz/rabbitmq-c/pull/879) (`x_refsource_MISC`)
- [https://github.com/alanxz/rabbitmq-c/commit/4777d0b5c58cb02966a04a85832436bd66ed5d1f](https://github.com/alanxz/rabbitmq-c/commit/4777d0b5c58cb02966a04a85832436bd66ed5d1f) (`x_refsource_MISC`)
- [https://github.com/alanxz/rabbitmq-c/releases/tag/v0.16.0](https://github.com/alanxz/rabbitmq-c/releases/tag/v0.16.0) (`x_refsource_MISC`)

### Affected packages

- `rabbitmq-c` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rabbitmq-c+in%3Atitle+-%3E+in%3Atitle))
  - 0.15.0@nixos-26.05
  - 0.15.0@nixos-unstable

## [CVE-2026-44235](https://nvd.nist.gov/vuln/detail/CVE-2026-44235)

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

**rabbitmq-c: size_t underflow in AMQP frame length computation leads to out-of-bounds read**
rabbitmq-c is a C-language AMQP client library for RabbitMQ. Prior to 0.16.0, a malicious AMQP server can send an undersized HEADER or METHOD frame during client login and cause unsigned size_t underflow in amqp_handle_input() in librabbitmq/amqp_connection.c. The parser subtracts HEADER_SIZE, fixed per-frame fields, and FOOTER_SIZE from state->target_size without first checking the minimum frame length. The wrapped encoded.len value is passed through amqp_decode_properties() to amqp_decode_table_internal(), where it defeats bounds checks and causes an out-of-bounds read and process crash. An on-path attacker can also trigger the issue when AMQP traffic is not protected by TLS with certificate validation. The demonstrated impact is denial of service, with no reliable memory disclosure or code execution shown. This issue is fixed in version 0.16.0.

### References

- [https://github.com/alanxz/rabbitmq-c/security/advisories/GHSA-9mmv-r8g3-qp46](https://github.com/alanxz/rabbitmq-c/security/advisories/GHSA-9mmv-r8g3-qp46) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/alanxz/rabbitmq-c/pull/878](https://github.com/alanxz/rabbitmq-c/pull/878) (`x_refsource_MISC`)
- [https://github.com/alanxz/rabbitmq-c/commit/1d3afbb056fee5cc9ea05680bf32288715d0d802](https://github.com/alanxz/rabbitmq-c/commit/1d3afbb056fee5cc9ea05680bf32288715d0d802) (`x_refsource_MISC`)
- [https://github.com/alanxz/rabbitmq-c/releases/tag/v0.16.0](https://github.com/alanxz/rabbitmq-c/releases/tag/v0.16.0) (`x_refsource_MISC`)

### Affected packages

- `rabbitmq-c` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rabbitmq-c+in%3Atitle+-%3E+in%3Atitle))
  - 0.15.0@nixos-26.05
  - 0.15.0@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564494
