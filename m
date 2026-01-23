From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.5.27 -> 1.6.4
Date: Fri, 23 Jan 2026 19:14:56 +0000
Message-ID: <461831.c3791901103@nixpkgs.nixlore.dev>
In-Reply-To: <461831@nixpkgs.nixlore.dev>
References: <461831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461831#issuecomment-3791901103
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Release notes summary (v1.5.27 → v1.6.4)

### v1.6.0 - Major Release (Oct 30, 2025)
- **Default policy changes:**
  - Added TLS 1.3 support
  - Added Post-Quantum key exchange
  - Removed CBC ciphersuites
- RFC9151 policy: Removes RSA key exchange and DHE cipher suites
- Added PQ-only policy support
- **Security fix:** Fixed validation issue in `s2n_connection_deserialize()` where malformed protocol version bytes could result in invalid connection state
- Rust MSRV upgraded from 1.63 to 1.72

### v1.6.1 (Nov 17, 2025)
- Adds pure ML-KEM-1024 support (`s2n_pure_mlkem_1024` KEM group)

### v1.6.2
- New API: `s2n_client_hello_get_random()`
- Allow multiple application contexts on a connection
- Warning level TLS alerts may now be non-fatal prior to version negotiation
- Added "strongly preferred" SupportedGroups for Security Policies

### v1.6.3 (Dec 15, 2025)
- Fixed TLS handshake when async cert callback is configured with multiple handshake messages per record

### v1.6.4 (Jan 5, 2026)
- Enables certificate intent validation by default (new API to disable: `s2n_config_disable_x509_intent_verification()`)
- Fixed incorrect `selected_key_exchange_group` for resumed TLS 1.2 connections
