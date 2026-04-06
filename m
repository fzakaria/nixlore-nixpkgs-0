From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Mon, 06 Apr 2026 13:52:29 +0000
Message-ID: <505505.c4192611174@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4192611174
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. The current handling of `credentialsFile` (pointing to an environment file containing `CLOUDFLARE_API_TOKEN=X`) is functional, but I think a better interface would be to use `CLOUDFLARE_API_TOKEN_FILE` instead, pointing to a file containing just the token. The current approach works, but I feel that allowing arbitrary environment variables in that file is a bit too permissive. On the other hand, changing it now would be a breaking change.

Breaking changes to the NixOS module require some release notes to be written as well, it might be better to keep the current behavior for now if it already works.

> 2\. The environment variables `IP4_PROVIDER` and `IP6_PROVIDER` are currently mapped to `providers.ipv4` and `providers.ipv6`, and I am still not sure when I should follow that kind of more structured mapping. None of the new options I added use that kind of structure. Is that the style people would expect me to follow for similar options as well?

It is actually up to the maintainer on how they structure their module options, If there isn’t a consistent pattern already, your current approach should be fine.
