From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Wed, 09 Dec 2026 02:44:17 +0000
Message-ID: <598716.c7538493857@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#issuecomment-7538493857
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd also need to revisit the readme comment just above. In the past the upstream build definition did not work with the default hooks.

Looks like the lower bound on terminal output is ~190 bytes *~30000K lines for ~55 MiB. (46 at 250K) The build has longer output lines than the `TERM=dumb` example above so we'd be cutting it close on output. (`-v` output would be over)
