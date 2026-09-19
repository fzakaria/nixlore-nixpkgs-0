From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sat, 19 Sep 2026 16:33:11 +0000
Message-ID: <554986.rc4053823201@nixpkgs.nixlore.dev>
In-Reply-To: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4053823201
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/terraform-backend.nix b/nixos/tests/terraform-backend.nix
> @@ -0,0 +1,111 @@
> [...]
> +{
> +  name = "terraform-backend";
> +  meta.maintainers = with lib.maintainers; [ kiara ];
> +
> +  nodes.machine = {
> +    services.terraform-backend = {
> +      enable = true;
> +      kmsKeyFile = kmsKey;

I suppose this triggers the warning. Not the end of the world, a lot of tests do that, but it'd be nice to have a more realistic example in the test.
Doesn't have to be a real fake metadata service, but something like a `machine.succeed` + safe `install` incantation would be helpful.
