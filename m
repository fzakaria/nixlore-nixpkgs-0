From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Mon, 19 Jan 2026 00:48:23 +0000
Message-ID: <481172.rc2702919283@nixpkgs.nixlore.dev>
In-Reply-To: <481172.rc2702035458@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.rc2702035458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2702919283
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "selfci";
> +  version = "0-unstable-2026-01-17";
> +
> +  src = fetchgit {
> +    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";

> Heh, if it goes down then it will simply break the package build. I don't really understand how radicle works, but is it possible to pull it from another "node" if your VPS were to go down?

While the radicle is p2p and the source code is redundantly stored in the network, the git link here is just a wrapper exposing git interface running on my $5 VPS. So when my VPS is down the link won't work. One would need to use radicle itself `rad clone rad:z2tDzYbAXxTQEKTGFVwiJPajkbeDU` to benefit from the redundancy directly.  https://github.com/NixOS/nix/pull/10567 would allow Nix to use rad directly, which would be sweet.

BTW. I thought NixOS / hydra / something was actually caching all the building sources so once this builds all NixOS users would be covered effectively forever, right? Just curious. I think that VPS easily has 99.9% uptime anyway.
