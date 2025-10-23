From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: 2.3.2 -> 2.4.0
Date: Thu, 23 Oct 2025 06:19:07 +0000
Message-ID: <453419.rc2454037365@nixpkgs.nixlore.dev>
In-Reply-To: <453419.patch.81e87b9bd8a8@nixpkgs.nixlore.dev>
References: <453419@nixpkgs.nixlore.dev> <453419.patch.81e87b9bd8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453419#discussion_r2454037365
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glauth/package.nix b/pkgs/by-name/gl/glauth/package.nix
> @@ -2,53 +2,56 @@
> [...]
> -    oath-toolkit
> -    openldap
> -  ];
> -
> -  modRoot = "v2";
> +  postPatch = ''
> +    substituteInPlace v2/internal/version/const.go \
> +      --replace-fail '"v2.3.1"' '"${finalAttrs.version}"'

Keep the 'v' prefix on the version number?
