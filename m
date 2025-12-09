From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nebula: short-circuit connectivity checks
Date: Tue, 09 Dec 2025 17:58:26 +0000
Message-ID: <469058.rc2603723706@nixpkgs.nixlore.dev>
In-Reply-To: <469058.rc2603602933@nixpkgs.nixlore.dev>
References: <469058@nixpkgs.nixlore.dev> <469058.rc2603602933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469058#discussion_r2603723706
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula/reload.nix b/nixos/tests/nebula/reload.nix
> @@ -72,7 +72,7 @@ in
>  
>        # Restart nebula to pick up the keys.
>        lighthouse.systemctl("restart nebula@smoke.service")
> -      lighthouse.succeed("ping -c5 10.0.100.1")
> +      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1")

Yup, missed the other file on my find/replace. Fixed.
