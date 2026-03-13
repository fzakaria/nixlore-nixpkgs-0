From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Fri, 13 Mar 2026 15:31:53 +0000
Message-ID: <481473.rc2931998173@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc2931602639@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc2931602639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2931998173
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

Anyway, thank you for the comments!
