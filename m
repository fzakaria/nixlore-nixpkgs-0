From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: catch QMP disconnect while waiting
Date: Wed, 11 Nov 2026 23:10:02 +0000
Message-ID: <556301.rc4544242277@nixpkgs.nixlore.dev>
In-Reply-To: <556301.rc4371924438@nixpkgs.nixlore.dev>
References: <556301@nixpkgs.nixlore.dev> <556301.rc4371924438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301#discussion_r4544242277
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/tests/machine/test_qmp.py b/nixos/lib/test-driver/src/tests/machine/test_qmp.py
> @@ -0,0 +1,177 @@
> [...]
> +def qmp_session() -> Iterator[tuple[QMPSession, QMPServer]]:
> +    client_sock, server_sock = socket.socketpair()
> +    server = QMPServer(server_sock)
> +    server.send(QMP_GREETING)
> +    thread, requests = respond_once(server, [{"return": {}}])
> +    session = QMPSession(client_sock)
> +
> +    thread.join(timeout=1)

I'll use 10 across the board.
