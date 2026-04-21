From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Tue, 21 Apr 2026 17:33:35 +0000
Message-ID: <509595.rc3119283631@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3112831429@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3112831429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3119283631
X-GitHub-Login: zimward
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

one thing to note for the environment vars for the wrappers later is that we should have a way of defining if the parent environment gets appended and in which order (like if PATH is inherited and the order)
