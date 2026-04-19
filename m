From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Sun, 19 Apr 2026 23:07:36 +0000
Message-ID: <509595.rc3107653661@nixpkgs.nixlore.dev>
In-Reply-To: <509595.patch.272320aec5f3@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.patch.272320aec5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3107653661
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snid/service.nix b/pkgs/by-name/sn/snid/service.nix
> @@ -141,22 +139,24 @@ in
> [...]
> -      c
> -    ]) cfg.backendCidrs
> -    ++ optional (cfg.defaultHostname != null) "-default-hostname=${cfg.defaultHostname}"
> -    ++ optional (cfg.nat46Prefix != null) "-nat46-prefix=${cfg.nat46Prefix}"
> -    ++ optional (cfg.backendPort != null) "-backend-port=${toString cfg.backendPort}"
> -    ++ optional (cfg.unixDirectory != null) "-unix-directory=${cfg.unixDirectory}"
> -    ++ optional cfg.proxyProto "-proxy-proto";
> +    ];

More of a nit, but I think the snid changes are fine to test this. But ultimately, it feels out of scope to put this in the same PR. To the same logic, we should add all usecases of `process.` options which are applicable which is more or less obviously wrong.
