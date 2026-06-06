From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: 0.24.1 -> 0.25.0; add nix-update-script, modernize
Date: Sat, 06 Jun 2026 17:16:53 +0000
Message-ID: <525109.rc3367926625@nixpkgs.nixlore.dev>
In-Reply-To: <525109.patch.eeb56f01e102@nixpkgs.nixlore.dev>
References: <525109@nixpkgs.nixlore.dev> <525109.patch.eeb56f01e102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525109#discussion_r3367926625
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -45,11 +46,13 @@ buildPythonPackage rec {
>      "test_instance_ip_grouping_key"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

FYI, this won't help ryantm. It already uses the default update script, it just refuses to make a PR because this package causes too many rebuilds:

https://nixpkgs-update-logs.nix-community.org/python3Packages.prometheus-client/2026-05-08.log
