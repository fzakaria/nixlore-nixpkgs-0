From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: fails to build with dynamic dhcp hostname
Date: Mon, 02 Feb 2026 14:26:12 +0000
Message-ID: <484623.c3835454292@nixpkgs.nixlore.dev>
In-Reply-To: <484623@nixpkgs.nixlore.dev>
References: <484623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484623#issuecomment-3835454292
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line should not be needed, you can remove it entirely. Zsh sets the HOST parameter itself on startup

https://github.com/zsh-users/zsh/blob/3e72a52e27d8ce8d8be0ee65ae5f77f756c06fda/Src/params.c#L855-L858

according to `gethostname()`.

Took me a while to figure out why zsh showed an empty hostname in the prompt when `hostname` cleary returned the one set by dhcp.
