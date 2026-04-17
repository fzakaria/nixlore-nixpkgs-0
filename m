From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 11:43:32 +0000
Message-ID: <509346.rc3099981050@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3095390810@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3095390810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3099981050
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      };
> +
> +      # Main WSGI service — starts after setup completes.
> +      systemd.services.linkding = {
> +        description = "linkding bookmark manager";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "linkding-setup.service" ];
> +        requires = [ "linkding-setup.service" ];

> I'll defer to you on this then!

:bowing_woman: thank you. I've removed `RemainAfterExit` (I think this is indeed more morally correct) and left `Requires` (for the reasons outlined above, i.e. the service doesn't get pulled in implicitly without it) everything is working from my end.
