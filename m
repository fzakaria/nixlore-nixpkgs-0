From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qh3: skip broken tests on darwin
Date: Thu, 09 Apr 2026 16:23:32 +0000
Message-ID: <507107.c4215783381@nixpkgs.nixlore.dev>
In-Reply-To: <507107@nixpkgs.nixlore.dev>
References: <507107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507107#issuecomment-4215783381
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda here are the full ones: https://gist.github.com/techknowlogick/8c046d66aec045f89c587c4366b23f8a

Although the last 25lines are:
```
       Last 25 log lines:
       >
       > /nix/store/8pj8ww74abkmghdqj8f2zc8wcvb7lxfg-python3.13-qh3-1.7.1/lib/python3.13/site-packages/qh3/asyncio/protocol.py:129: ConnectionError
       > ------------------------------ Captured log setup ------------------------------
       > DEBUG    asyncio:selector_events.py:64 Using selector: KqueueSelector
       > ------------------------------ Captured log call -------------------------------
       > DEBUG    quic:tls.py:1900 [5c93b3d3cf64d841] TLS: Advertising to peer post-quantum algorithm using X25519ML768 (0x11EC)
       > DEBUG    quic:tls.py:1963 [5c93b3d3cf64d841] ECH: GREASE extension added to ClientHello
       > DEBUG    quic:tls.py:3098 [5c93b3d3cf64d841] TLS CLIENT_HANDSHAKE_START -> CLIENT_EXPECT_SERVER_HELLO
       > DEBUG    quic:connection.py:3130 [5c93b3d3cf64d841] FIRSTFLIGHT -> CONNECTED
       > DEBUG    quic:tls.py:2484 [5c93b3d3cf64d841] TLS: Post-quantum safety achieved using X25519ML768 (key-exchange)
       > DEBUG    quic:connection.py:3170 [5c93b3d3cf64d841] Negotiated protocol version 0x00000001 (VERSION_1)
       > DEBUG    quic:tls.py:3098 [5c93b3d3cf64d841] TLS CLIENT_EXPECT_SERVER_HELLO -> CLIENT_EXPECT_ENCRYPTED_EXTENSIONS
       > DEBUG    quic:tls.py:3098 [5c93b3d3cf64d841] TLS CLIENT_EXPECT_ENCRYPTED_EXTENSIONS -> CLIENT_EXPECT_CERTIFICATE_REQUEST_OR_CERTIFICATE
       > DEBUG    quic:connection.py:1433 [5c93b3d3cf64d841] Discarding epoch 0
       > DEBUG    quic:tls.py:3098 [5c93b3d3cf64d841] TLS CLIENT_EXPECT_CERTIFICATE_REQUEST_OR_CERTIFICATE -> CLIENT_EXPECT_CERTIFICATE_VERIFY
       > DEBUG    quic:connection.py:1185 [5c93b3d3cf64d841] Error: 298, reason: unable to get local issuer certificate (empty CA store), frame_type: 6
       > DEBUG    quic:connection.py:711 [5c93b3d3cf64d841] Connection close sent (code 0x12A, reason unable to get local issuer certificate (empty CA store))
       > DEBUG    quic:connection.py:3130 [5c93b3d3cf64d841] CONNECTED -> CLOSING
       > DEBUG    quic:connection.py:1433 [5c93b3d3cf64d841] Discarding epoch 2
       > DEBUG    quic:connection.py:1433 [5c93b3d3cf64d841] Discarding epoch 3
       > DEBUG    quic:connection.py:3130 [5c93b3d3cf64d841] CLOSING -> TERMINATED
       > =========================== short test summary info ============================
       > FAILED tests/test_ech.py::test_ech_accepted - ConnectionError
       > FAILED tests/test_ech.py::test_grease_ech_no_rejection - ConnectionError
       > ================= 2 failed, 441 passed, 1 deselected in 24.31s =================
```
