From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Sat, 14 Mar 2026 16:12:44 +0000
Message-ID: <481473.rc2935459537@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc2931602639@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc2931602639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2935459537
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

I added some comments and a release note.
