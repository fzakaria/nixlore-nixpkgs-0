From: "tlater-famedly" <tlater-famedly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: resolveLocalQueries with resolved
Date: Thu, 12 Nov 2026 13:34:33 +0000
Message-ID: <539991.c6825068712@nixpkgs.nixlore.dev>
In-Reply-To: <539991@nixpkgs.nixlore.dev>
References: <539991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539991#issuecomment-6825068712
X-GitHub-Login: tlater-famedly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Further care must be taken if DNS servers are received using DHCP and other dynamic host configuration tools.

That is simply not possible, right? AIU systemd/systemd#33973, resolved will always race all configured DNS servers, so if there are any servers added via DHCP they will also be contacted, skipping configuration set by unbound.
