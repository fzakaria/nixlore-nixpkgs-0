From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 18:40:17 +0000
Message-ID: <433676.rc2511589701@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2511551179@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2511551179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511589701
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -66,6 +70,61 @@ in
> [...]
> +        combined;
> +
> +      preConfigure = ''
> +        export NGX_RUSTC_OPT="--config ${src}/.cargo/config.toml"
> +        export OPENSSL_NO_VENDOR=1
> +      '';
> +
> +      inputs = [

The other Nginx modules also just use "inputs". I'd propose to either leave that in, or to refactor the split between nativeBuildInputs and buildInputs for all Nginx modules (which would likely warrant a separate PR and should not delay this one.)
