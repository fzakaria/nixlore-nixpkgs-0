From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Mon, 22 Jun 2026 17:02:41 +0000
Message-ID: <533995.rc3454060621@nixpkgs.nixlore.dev>
In-Reply-To: <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3454060621
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -83,6 +132,18 @@ in
>                default = 7476;
>                description = "The port qui listens on.";
>              };
> +
> +            sessionSecretFile = mkOption {

Good point about the handling of this setting and `LoadCredentials`. Is there anything against leaving this like before? That way we could avoid an option rename and the extra `LoadCredential` logic. 

Making it optional is a nice extra benefit of the env var approach.
