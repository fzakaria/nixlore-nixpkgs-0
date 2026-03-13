From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Fri, 13 Mar 2026 15:14:21 +0000
Message-ID: <481473.rc2931872714@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc2931602639@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc2931602639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2931872714
X-GitHub-Login: flokli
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

Yes, the commit message explains it a bit, but please add a comment above all this logic, to explain we do this to determine [networking.defaultGateway.interface](https://search.nixos.org/options?channel=25.11&query=networking+gateway&show=networking.defaultGateway.interface) if it's not set.

It should also be visible by looking at the code, not just at the `git blame`.

And maybe extend the description of that option to mention it tries to detect the gateway automatically, by trying to find a suitable interface where the configured address' network includes the gateway IP.

The whole change of logic (new target etc) should probably also be mentioned in the release notes, so people migrating to the next release understand what changed.

I still think it's a bit spooky (how does it behave if you have two interfaces that would match?) and would prefer to just enforce `networking.defaultGateway.interface` to be set if you configure addresses on more than one interface, but it's also scripted networking, which I stopped using a while ago, so I don't have a super strong opinion on it.
