From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sat, 19 Sep 2026 16:50:42 +0000
Message-ID: <554986.rc4053873232@nixpkgs.nixlore.dev>
In-Reply-To: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4053873232
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/terraform-backend.nix b/nixos/tests/terraform-backend.nix
> @@ -0,0 +1,111 @@
> [...]
> +  name = "terraform-backend";
> +  meta.maintainers = with lib.maintainers; [ kiara ];
> +
> +  nodes.machine = {
> +    services.terraform-backend = {
> +      enable = true;
> +      kmsKeyFile = kmsKey;
> +    };

Since the HTTP Basic auth setting is a *bad* strategy anyway, this test is a bit incomplete. It would be better to test a realistic deployment scenario with openbao instead.
