From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 18:21:35 +0000
Message-ID: <547487.rc3699973544@nixpkgs.nixlore.dev>
In-Reply-To: <547487.r4839268975@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.r4839268975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3699973544
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
> @@ -202,6 +241,33 @@ let
> [...]
> +              server.systemctl("stop forgejo.service")
> +              server.succeed("rm ${authKeys} ${authPrincipals}")
> +
> +              server.systemctl("start forgejo.service")
> +              server.wait_for_unit("forgejo.service")
> +              server.wait_for_open_port(3000)
> +
> +              # RUN_AT_START cron jobs fire asynchronously after startup — poll.

```suggestion
              # RUN_AT_START cron jobs run some time after startup
```
restates the lines under it
