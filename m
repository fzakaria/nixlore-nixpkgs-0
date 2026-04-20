From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 21:18:10 +0000
Message-ID: <509595.rc3113731691@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3112831429@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3112831429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113731691
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +            {
> +                      "--port" = "8080";
> +                      "--verbose" = true;
> +                      "--host" = [ "localhost" "0.0.0.0" ];
> +                      "--config" = { value = "/etc/foo.conf"; order = 500; };
> +                    }'';
> +        };
> +      env = mkOption {

env can probably be in another PR, where we can use it to set environment in the systemd service. I don't want to introduce a wrapper yet and changing the systemd implementation would increase the scope of this PR a bit, so removing it is probably the safest option for now
