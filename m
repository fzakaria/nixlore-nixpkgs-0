From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-ssh: init at 1.4.2
Date: Thu, 27 Nov 2025 20:02:16 +0000
Message-ID: <465634.rc2569883818@nixpkgs.nixlore.dev>
In-Reply-To: <465634.patch.fd4160770720@nixpkgs.nixlore.dev>
References: <465634@nixpkgs.nixlore.dev> <465634.patch.fd4160770720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465634#discussion_r2569883818
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-ssh/package.nix b/pkgs/by-name/ne/networkmanager-ssh/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  passthru = {
> +    networkManagerPlugin = "VPN/nm-ssh-service.name";
> +  };
> +
> +  meta = with lib; {
> +    description = "SSH VPN integration for NetworkManager";
> +    license = licenses.gpl2Plus;
> +  };

1. `with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary
2. Really poor meta, needs more fields to be set (homepage, platforms, you as a maintainer[^2])
```suggestion
  meta = {
    description = "SSH VPN integration for NetworkManager";
    homepage = "https://github.com/danfruehauf/NetworkManager-ssh";
    license = licenses.gpl2Plus;
    inherit (networkmanager.meta) platforms;
  };
```

[^1]: `with` before small scopes, like lists, is fine
[^2]: you must add yourself (optionally with other willing folks) as a maintainer of the initiated package. maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
