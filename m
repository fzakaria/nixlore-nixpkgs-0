From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Wed, 24 Dec 2025 12:17:40 +0000
Message-ID: <440052.rc2645575044@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457003477@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457003477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2645575044
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +        username = "concourse";
> +        database = "concourse";
> +        password = "random";
> +      in
> +      { config, pkgs, ... }:
> +      {
> +        users = {
> +          users.${config.services.concourse.web.user} = {

i think `users.users.<web user or worker user>` should be put into module config and transparent to end users
