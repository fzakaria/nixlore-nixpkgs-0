From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.optimise: cleanups
Date: Tue, 21 Oct 2025 15:35:18 +0000
Message-ID: <453638.c3427299881@nixpkgs.nixlore.dev>
In-Reply-To: <453638@nixpkgs.nixlore.dev>
References: <453638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453638#issuecomment-3427299881
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure. I think the hard link optimization can be done in three ways:
- synchronously with `nix.settings.auto-optimise-store = true;`
- asynchronously with this
- not at all or occasionally with `--auto-optimise-store` or `nix-store --optimise`

These three choices should be mutually exclusive as far as NixOS is concerned, but an option `nix.optimise.enable` could refer to either of the first two.

Your proposal is arguably no worse than `nix.optimise.automatic`, but I think we should take this opportunity to improve clarity in the option structure; I'd rather both users once than twice if possible.

One way to represent this unambigously is to have `nix.optimise.mode` of type `enum [null "sync" "async"]`.
Maybe all the async options should be moved into `nix.optimise.async` for clarity?
