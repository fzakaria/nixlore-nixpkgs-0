From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add compat for IP SANs to minica fallback
Date: Mon, 12 Jan 2026 04:59:42 +0000
Message-ID: <479212.rc2680875246@nixpkgs.nixlore.dev>
In-Reply-To: <479212.patch.51d1c22f8512@nixpkgs.nixlore.dev>
References: <479212@nixpkgs.nixlore.dev> <479212.patch.51d1c22f8512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479212#discussion_r2680875246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -300,6 +305,7 @@ in
>            builtin.wait_for_unit("renew-triggered.target")
>  
>            check_issuer(builtin, cert, "pebble")
> +          check_ip(builtin, cert, ip)

This works, but I want to check the IP SAN down one subtest down with the minica issuer. Not sure why the domain down there does not have the IP SAN, but only the cert attrname.
