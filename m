From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: 2.3.2 -> 2.4.0
Date: Thu, 23 Oct 2025 06:26:05 +0000
Message-ID: <453419.rc2454049580@nixpkgs.nixlore.dev>
In-Reply-To: <453419.patch.81e87b9bd8a8@nixpkgs.nixlore.dev>
References: <453419@nixpkgs.nixlore.dev> <453419.patch.81e87b9bd8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453419#discussion_r2454049580
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glauth/package.nix b/pkgs/by-name/gl/glauth/package.nix
> @@ -2,53 +2,56 @@
> [...]
> +      --replace-fail '"v2.3.1"' '"v${finalAttrs.version}"'
> +  '';
>  
> -  # Disable go workspaces to fix build.
> -  env.GOWORK = "off";
> +  # Builds without go workspace fail with mysterious errors
> +  overrideModAttrs = _: {
> +    buildPhase = ''

Should this buildPhase also have runHook preBuild etc.?
