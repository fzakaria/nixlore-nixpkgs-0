From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nspawn-container: hash name, remove assertion
Date: Wed, 08 Jul 2026 00:40:41 +0000
Message-ID: <539117.rc3540507661@nixpkgs.nixlore.dev>
In-Reply-To: <539117.rc3540006115@nixpkgs.nixlore.dev>
References: <539117@nixpkgs.nixlore.dev> <539117.rc3540006115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539117#discussion_r3540507661
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -124,6 +125,13 @@ def mk_veth(
> [...]
>  ) -> typing.Generator[None, None, None]:
>      host_intf_name = f"{container_name}-{container_intf_name}"
> +    # If the names for systemd-nspawn containers are too long,
> +    # the generated bridge interface names will surpass the
> +    # kernel limit IFNAMSIZ (15 characters + '\0').
> +    if len(host_intf_name) > 15:
> +        hashed = hashlib.sha256(host_intf_name.encode()).hexdigest()[:6]
> +        host_intf_name = f"{host_intf_name[:8]}-{hashed}"

🙈 

Sorry for the noise!
