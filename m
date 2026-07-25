From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modsecurity_standalone: pcre -> pcre2
Date: Sat, 25 Jul 2026 20:52:10 +0000
Message-ID: <545558.rc3651010900@nixpkgs.nixlore.dev>
In-Reply-To: <545558.patch.1993a70695b6@nixpkgs.nixlore.dev>
References: <545558@nixpkgs.nixlore.dev> <545558.patch.1993a70695b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545558#discussion_r3651010900
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--enable-static"
>      "--with-curl=${curl.dev}"
>      "--with-apxs=${apacheHttpd.dev}/bin/apxs"
> -    "--with-pcre=${pcre.dev}"
> +    "--with-pcre2=${lib.getDev pcre2}/bin/pcre2-config"

i am always scared when i see `-config` executables passed like this, but seems this didn't actually break cross, so i am happy. Ty!
