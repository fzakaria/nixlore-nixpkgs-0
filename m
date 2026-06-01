From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: harden postExtract for app.asar layout
Date: Mon, 01 Jun 2026 22:04:30 +0000
Message-ID: <525470.rc3337437064@nixpkgs.nixlore.dev>
In-Reply-To: <525470.rc3337387463@nixpkgs.nixlore.dev>
References: <525470@nixpkgs.nixlore.dev> <525470.rc3337387463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525470#discussion_r3337437064
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -1,35 +1,62 @@
> [...]
> +      if [ "''${#unpackFiles[@]}" -gt 0 ]; then
> +        oldIFS="$IFS"
> +        IFS=,
> +        ${lib.getExe asar} pack "$appRoot" "$out/resources/app.asar" \
> +          --unpack "{''${unpackFiles[*]}}"
> +        IFS="$oldIFS"
> +      else
> +        ${lib.getExe asar} pack "$appRoot" "$out/resources/app.asar"

Yup, confirmed this works, let's go with it
