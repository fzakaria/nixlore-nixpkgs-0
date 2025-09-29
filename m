From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_ssl_cert: fix /bin/cat
Date: Mon, 29 Sep 2025 13:01:31 +0000
Message-ID: <447169.rc2387877879@nixpkgs.nixlore.dev>
In-Reply-To: <447169.patch.7542a465283e@nixpkgs.nixlore.dev>
References: <447169@nixpkgs.nixlore.dev> <447169.patch.7542a465283e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447169#discussion_r2387877879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
> @@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
>      "MANDIR=$(out)/share/man"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace check_ssl_cert --replace-fail \
> +      /bin/cat \
> +      ${coreutils}/bin/cat

```suggestion
      ${lib.getExe' coreutils "cat"}
```
But why not just `cat` since coreutils is added to the PATH anyway?
