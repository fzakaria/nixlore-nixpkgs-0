From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-appservice-discord: `nodeAppDir` missing error after update to 26.05
Date: Fri, 05 Jun 2026 13:13:15 +0000
Message-ID: <527654.c4631848152@nixpkgs.nixlore.dev>
In-Reply-To: <527654@nixpkgs.nixlore.dev>
References: <527654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527654#issuecomment-4631848152
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Ross Brunton (2026-06-05 12:23 CEST):
> However, the following does seem to work and produce (as far as I can
> tell) a functioning bridge:
>
> ```nix
> package = pkgs.matrix-appservice-discord.overrideAttrs(old: {
> passthru.nodeAppDir = "bin";
> });
> ```
>
> So it looks like `bin` is sufficient for the path.

If both the package and module now work fine without setting a path to
the node dependencies directory, we might as well just skip setting the
`WorkingDirectory` in the service's config entirely. This is the only
place where that `nodeAppDir` path is used.

Could you try unsetting the `WorkingDirectory` in the module and confirm
whether the service is running fine without it?
