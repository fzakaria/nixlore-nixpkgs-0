From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aMQTT: Denial of Service (DoS) via Memory Leak in Unmanaged QoS 2 Session Handshakes
Date: Sat, 21 Nov 2026 13:05:31 +0000
Message-ID: <591296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591296
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3597)

## [CVE-2026-130176](https://tracker.security.nixos.org/suggestions/by-id/76390) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-130176))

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

**aMQTT: Denial of Service (DoS) via Memory Leak in Unmanaged QoS 2 Session Handshakes**
aMQTT is an open source MQTT broker and client. From 0.11.0 until 0.12.1, the QoS 2 transaction handler in amqtt/mqtt/protocol/handler.py, _handle_qos2_message_flow(), can retain transaction state and packet identifiers when a client disconnects before the handshake completes, unlike QoS 1 flows that expire after the default five-second timeout. A remote client can repeatedly begin QoS 2 flows and disconnect without maintaining long-lived connections; anonymous clients can do this with the default configuration, while authenticated deployments remain affected when a client may initiate QoS 2 flows. The retained state grows broker memory until resource exhaustion can terminate the process; no confidentiality or integrity impact is identified. This issue is fixed in version 0.12.1.

### References

- [https://github.com/Yakifo/amqtt/security/advisories/GHSA-wcqj-wx85-c75p](https://github.com/Yakifo/amqtt/security/advisories/GHSA-wcqj-wx85-c75p) (`x_refsource_CONFIRM`)
- [https://github.com/Yakifo/amqtt/pull/404](https://github.com/Yakifo/amqtt/pull/404) (`x_refsource_MISC`)
- [https://github.com/Yakifo/amqtt/commit/2755fd801a6f95e9b73e11116948b57a95348466](https://github.com/Yakifo/amqtt/commit/2755fd801a6f95e9b73e11116948b57a95348466) (`x_refsource_MISC`)
- [https://github.com/Yakifo/amqtt/commit/64a6f8c3ebc47640f2e092885c1d504c8f34f1af](https://github.com/Yakifo/amqtt/commit/64a6f8c3ebc47640f2e092885c1d504c8f34f1af) (`x_refsource_MISC`)
- [https://github.com/Yakifo/amqtt/releases/tag/v0.12.1](https://github.com/Yakifo/amqtt/releases/tag/v0.12.1) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.amqtt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.amqtt+in%3Atitle))
  - 2022-05-29@release-26.05
- `python314Packages.amqtt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.amqtt+in%3Atitle))
  - 2022-05-29@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591296
