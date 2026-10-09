From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Fri, 09 Oct 2026 09:24:18 +0000
Message-ID: <571668.c6078151136@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6078151136
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are two containers involved here:

1. the one nix build creates, also known as nix build sandbox
2. the one systemd-nspawn creates inside the nix build sandbox

We can fix owner in two places.

My previous suggestion is to fix it in 1: make /nix/store owned by root in the build sandbox.

Another option is to fix it in 2.  `--bind-ro=/nix/store:/nix/store:rootidmap` of systemd-nspawn should do this, but the NixOS test fails to start containers with this option in the nix build sandbox.  (I guess the bindfs you mentioned also aims to fix it in 2.)
