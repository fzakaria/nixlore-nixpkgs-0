From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg_owt: 0-unstable-2026-10-30 -> 0-unstable-2026-11-11
Date: Thu, 12 Nov 2026 01:20:52 +0000
Message-ID: <578055.c6811547172@nixpkgs.nixlore.dev>
In-Reply-To: <578055@nixpkgs.nixlore.dev>
References: <578055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578055#issuecomment-6811547172
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to analysis by GPT-6.1-Sol, these embedded TLS certificates aren't actually used

- TLS connections: OpenSSLAdapter::CreateContext() loads the bundled roots and enables peer verification. However, the TURN socket code selects this TLS path only for PROTO_TLS. Plain TCP does not enable it. CA loading and verification (https://github.com/desktop-app/tg_owt/blob/020feec5c040fdae2cf752c2c2be62ddde7c236d/src/rtc_base/openssl_adapter.cc#L956-L1000), TURN protocol selection (https://github.com/desktop-app/tg_owt/blob/020feec5c040fdae2cf752c2c2be62ddde7c236d/src/p2p/base/turn_port.cc#L399-L427).
- Call media using DTLS: OpenSSLStreamAdapter::VerifyPeerCertificate() compares the peer certificate’s digest against the expected fingerprint. It does not authenticate the peer through the bundled CA roots. This was already the behavior before the update. Fingerprint verification (https://github.com/desktop-app/tg_owt/blob/020feec5c040fdae2cf752c2c2be62ddde7c236d/src/rtc_base/openssl_stream_adapter.cc#L1079-L1109).
- Telegram’s configuration: The older engine configures TURN over UDP. Native v2 configures UDP or plain TCP, correcting my earlier UDP-only claim. The compiled reference engine constructs turn: URLs, without requesting TLS. These configurations do not select the PROTO_TLS path that consumes the roots. Older engine (https://github.com/TelegramMessenger/tgcalls/blob/1c236c09f8d8569fead14bd68000618a52051225/tgcalls/NetworkManager.cpp#L158-L176), native v2 (https://github.com/TelegramMessenger/tgcalls/blob/1c236c09f8d8569fead14bd68000618a52051225/tgcalls/v2/NativeNetworkingImpl.cpp#L612-L626), reference engine (https://github.com/TelegramMessenger/tgcalls/blob/1c236c09f8d8569fead14bd68000618a52051225/tgcalls/v2/InstanceV2ReferenceImpl.cpp#L748-L763).
