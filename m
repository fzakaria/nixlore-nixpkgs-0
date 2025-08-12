From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Make sure network is fully configured before starting
Date: Tue, 12 Aug 2025 15:11:58 +0000
Message-ID: <432867.c3179774386@nixpkgs.nixlore.dev>
In-Reply-To: <432867@nixpkgs.nixlore.dev>
References: <432867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432867#issuecomment-3179774386
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wondering. What would be a scenario where it's useful for SSHd to start earlier?

It's about it trying to start at all. Link-local addressing usually still helps you to ssh in, even if you borked up your config. But that's not the point, network-online.target is a hack/ workaround for client applications that fail very badly if "there's no internet connection". Not something for server processes, definitely not in the general case. Do this in downstream NixOS config if you have to bind on individual addresses, or use socket activation.
