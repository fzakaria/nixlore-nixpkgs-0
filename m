From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Sat, 18 Jul 2026 00:09:46 +0000
Message-ID: <540857.rc3607064754@nixpkgs.nixlore.dev>
In-Reply-To: <540857.rc3586695360@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.rc3586695360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3607064754
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -72,15 +73,22 @@ in
> [...]
> -          "systemd"
> -          "s6"
> -        ]
> -      );
> -
> -      default = [ ];
> -      apply = v: lib.unique v;
> +      type = types.submodule {

Be smart to split this type out of service.nix maybe into a file called `notificationProtocol.nix` just to make it easier for people who have created a custom readiness protocol to add support for it in modular services. See below:
```nix
{
	notificationProtocol =  {
		systemd = true; 
		s6 = true;
		redox = true; # Socket activation
		windows = true; # Windows AppReadiness
		openrc = true; 
		dinit = true; 
		runinit = true;
		rc-d = true;
		launchd = true; # Socket activation
	};
}
```
