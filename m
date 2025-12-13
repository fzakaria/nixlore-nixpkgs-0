From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Forward Secrecy Violation in WolfSSL TLS 1.3
Date: Sat, 13 Dec 2025 16:05:00 +0000
Message-ID: <470471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470471
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-11935](https://nvd.nist.gov/vuln/detail/CVE-2025-11935)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0012)
- affected package maintainers: cc `@vifino`, `@fabaff`

## Description

With TLS 1.3 pre-shared key (PSK) a malicious or faulty server could ignore the request for PFS (perfect forward secrecy) and the client would continue on with the connection using PSK without PFS. This happened when a server responded to a ClientHello containing psk_dhe_ke without a key_share extension. The re-use of an authenticated PSK connection that on the clients side unexpectedly did not have PFS, reduces the security of the connection.

Affected packages
- `wolfssl` (5.8.2@nixos-25.05, 5.8.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470471
