From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Mon, 06 Apr 2026 13:38:57 +0000
Message-ID: <505505.c4192550783@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4192550783
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn I have force-pushed the changes with a detailed commit message explaining them. I am also not using Nix myself yet, so I may still be missing some Nixpkgs conventions. I have two questions:

1. The current handling of `credentialsFile` (pointing to an environment file containing `CLOUDFLARE_API_TOKEN=X`) is functional, but I think a better interface would be to use `CLOUDFLARE_API_TOKEN_FILE` instead, pointing to a file containing just the token. The current approach works, but I feel that allowing arbitrary environment variables in that file is a bit too permissive. On the other hand, changing it now would be a breaking change.

2. The environment variables `IP4_PROVIDER` and `IP6_PROVIDER` are currently mapped to `providers.ipv4` and `providers.ipv6`, and I am still not sure when I should follow that kind of more structured mapping. None of the new options I added use that kind of structure. Is that the style people would expect me to follow for similar options as well?
