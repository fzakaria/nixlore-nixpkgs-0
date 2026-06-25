From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 14:55:05 +0000
Message-ID: <527621.rc3475367730@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473739880@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473739880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3475367730
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,442 @@
> [...]
> +                    description = ''
> +                      List of addresses and ports to listen to.
> +                    '';
> +                  };
> +                };
> +              }
> +            );
> +            default = [

Yes, that's intentional. Assigning `services.matrix-authentication-service.settings.http.listeners` replaces the default list entirely rather than merging with it. Users who need additional listeners are expected to specify the complete listener set explicitly.
