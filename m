From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsedmarc: 10.4.3 -> 11.0.1
Date: Fri, 04 Sep 2026 16:04:40 +0000
Message-ID: <559947.rc3935771322@nixpkgs.nixlore.dev>
In-Reply-To: <559947.patch.085300f1d146@nixpkgs.nixlore.dev>
References: <559947@nixpkgs.nixlore.dev> <559947.patch.085300f1d146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559947#discussion_r3935771322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -95,6 +98,12 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    echo "nameserver 127.0.0.1" > resolv.conf
> +    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf) \
> +      LD_PRELOAD=${libredirect}/lib/libredirect.so
> +  '';
> +
>    disabledTests = [
>      # contacts DNS servers at 1.1.1.1 and 8.8.8.8
>      "test_general_dns_settings_with_defaults"

Can this now be enabled?
