From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 21:48:54 +0000
Message-ID: <510072.rc4160846133@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc4160587151@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc4160587151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4160846133
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins-community.nix b/nixos/tests/buildstream-plugins-community.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      # buildbox-casd finds `buildbox-fuse` on PATH and defaults to real
> +      # FUSE-based staging, which needs `/dev/fuse` and a working mount
> +      # path that the Nix build sandbox can't provide. Running here as a
> +      # VM test instead exercises the real FUSE-backed path.

BuildStream needs Buildbox to run the CAS daemon and sandbox in the plugin tests. It's part of test coverage, and I think its a nice-to-have. I'd like to be sure it works under Nix as well.
