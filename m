From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: add passwordlessSyncUsers option
Date: Wed, 16 Sep 2026 22:02:48 +0000
Message-ID: <563958.rc4031196974@nixpkgs.nixlore.dev>
In-Reply-To: <563958.patch.79b249f68671@nixpkgs.nixlore.dev>
References: <563958@nixpkgs.nixlore.dev> <563958.patch.79b249f68671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563958#discussion_r4031196974
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -91,6 +105,10 @@ in
>            assertion = (config.users.users.${user} or { }) != { };
>            message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
>          }
> +        {
> +          assertion = all (name: builtins.hasAttr name config.users.users) cfg.passwordlessSyncUsers;
> +          message = "noctalia-greeter: every passwordless sync user must be a configured system user.";

```suggestion
          message = "noctalia-greeter: every passwordless sync user must be a configured user.";
```

NixOS's configuration system has the term `system user` to refer to users that services run under, I'd suggest just removing the word system to be a bit clearer here.
