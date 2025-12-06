From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Sat, 06 Dec 2025 15:07:29 +0000
Message-ID: <460981.rc2594990746@nixpkgs.nixlore.dev>
In-Reply-To: <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev> <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#discussion_r2594990746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
> @@ -20,38 +21,167 @@ stdenv.mkDerivation rec {
> [...]
> +      --subst-var-by out $out
> +    chmod +x $out/bin/jmeter
> +
>      substituteInPlace $out/bin/create-rmi-keystore.sh --replace \
>        "keytool -genkey" \
>        "${jre}/lib/openjdk/jre/bin/keytool -genkey"
>  
> +    # Fix mirror-server.sh classpath: discover actual jar names at build time

I would avoid the variables here to make this a bit shorter
