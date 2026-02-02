From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: fails to build with dynamic dhcp hostname
Date: Mon, 02 Feb 2026 15:28:46 +0000
Message-ID: <484623.c3835876183@nixpkgs.nixlore.dev>
In-Reply-To: <484623@nixpkgs.nixlore.dev>
References: <484623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484623#issuecomment-3835876183
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hostname seems to be a vague term, DHCP allows a short form or an fqdn. I thing the kernel does not care. `networking.hostName` defines it as the short form. ZSH seems to treat the hostname as an fqdn and provides `%m` for the short form (removing the domain part itself) and `%M` for the long form.

I would agree that on NixOS where the kernel hostname is canocially the short form, the `HOST` variable needs to be set to the dynamic fqdn using `hostname`.
