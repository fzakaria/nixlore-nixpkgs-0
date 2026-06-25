From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-{gateway,remote}: remove TLS support
Date: Thu, 25 Jun 2026 13:49:57 +0000
Message-ID: <535263.c4800042278@nixpkgs.nixlore.dev>
In-Reply-To: <535263@nixpkgs.nixlore.dev>
References: <535263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535263#issuecomment-4800042278
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently journal-upload just crashes when connecting to HTTP2.

https://github.com/systemd/systemd/issues/39166

I am getting more and more convinced we should build systemd with `-Dremote=false`. Non of this code works and it's all unmaintained buggy trash.

Pushed a fix by disabling http2 on nginx.... *sigh*
