From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Fri, 13 Mar 2026 15:31:26 +0000
Message-ID: <481473.rc2931994865@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc2931602639@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc2931602639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2931994865
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -51,6 +51,55 @@ let
> [...]
> +    let
> +      prefix = lib.take net.prefixLength (parseAddr.${v} net.address);
> +      match = lib.zipListsWith (a: b: a == b) prefix (parseAddr.${v} addr);
> +    in
> +    lib.all lib.id match;
> +
> +  # Checks if the interface `iface` is that of the `gateway`
> +  isGateway =

> It should also be visible by looking at the code, not just at the git blame.

Sure, I will try to make this cleaner.

> The whole change of logic (new target etc) should probably also be mentioned in the release notes, so people migrating to the next release understand what changed.

Technically there should be no noticeable change, but ok.

> would prefer to just enforce networking.defaultGateway.interface to be set if you configure addresses on more than one interface, but it's also scripted networking, which I stopped using a while ago, so I don't have a super strong opinion on it.

Uhm, I thought about this: I figured that since the networkd backend manages to do it without explicitely setting the interface, the other backend ought to do as well. It would be slightly less convenient for the users but not that big of a deal. If you think this is too magic I can drop it.

> how does it behave if you have two interfaces that would match?

I haven't actually tested this, but each matching interface will run the commands to set the default gateway. It shouldn't be a problem though, because they're are idempotent.
