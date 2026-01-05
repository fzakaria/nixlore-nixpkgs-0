From: "bivsk" <bivsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 02:19:49 +0000
Message-ID: <476561.rc2660126233@nixpkgs.nixlore.dev>
In-Reply-To: <476561.rc2660117552@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev> <476561.rc2660117552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#discussion_r2660126233
X-GitHub-Login: bivsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
> @@ -17,6 +18,10 @@ buildNpmPackage rec {
>      hash = "sha256-zERwrvioPwGm/351kYuK9S3uOrrzs/6OFPRdNSSr7Tc=";
>    };
>  
> +  # Building against nodejs-24 is not yet supported by upstream.
> +  # https://github.com/microsoft/inshellisense/issues/369
> +  nodejs = pkgs.nodejs_20;

Leave it as is for now, or do you think it'd be best to just up the node version now? I'd like to hope upstream supports 24+ by the time 20 is EOL, but might be wishful thinking.
