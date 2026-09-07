From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: avoid generating an empty /etc/consul-addrs.json file
Date: Mon, 07 Sep 2026 14:31:13 +0000
Message-ID: <550841.rc3950658872@nixpkgs.nixlore.dev>
In-Reply-To: <550841.patch.1ea64279c93c@nixpkgs.nixlore.dev>
References: <550841@nixpkgs.nixlore.dev> <550841.patch.1ea64279c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550841#discussion_r3950658872
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -233,41 +233,34 @@ in
> [...]
> +                  # Determine interface addresses
> +                  getAddrOnce () {
> +                    ip ${family} addr show dev "$1" scope global \
> +                      | awk -F '[ /\t]*' '/inet/ {print $3}' | head -n 1
> +                  }
> +                  getAddr () {
> +                    ADDR="$(getAddrOnce $1)"
> +                  done

I believe there's some missing code between these two lines.
