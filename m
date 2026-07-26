From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sun, 26 Jul 2026 17:32:31 +0000
Message-ID: <535595.rc3653038387@nixpkgs.nixlore.dev>
In-Reply-To: <535595.rc3650164019@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.rc3650164019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3653038387
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +          dialtimeout = "10ms";
> +          readtimeout = "10ms";
> +          writetimeout = "10ms";
> +          pool = {
> +            maxidle = 16;
> +            maxactive = 64;
> +            idletimeout = "300s";
> +          };

I just copied them over from `services.dockerRegistry`. I don't know that much about docker registries (I don't even have one, I have Nix for packaging :P). I assume that there is a reason that these are set, however I couldn't verify that, since these options were set since >8 years ago (#44546).

We can surely check if this is still needed, but this is out-of-scope for this PR imo.
