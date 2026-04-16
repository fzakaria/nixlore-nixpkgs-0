From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Thu, 16 Apr 2026 18:13:19 +0000
Message-ID: <509346.rc3095390810@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3095390810
X-GitHub-Login: pyrox0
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

```suggestion
```
You don't need both `after` and `requires`, since `requires` is implicit when `after` is used.
