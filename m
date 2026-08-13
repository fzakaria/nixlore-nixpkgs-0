From: "plrigaux" <plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sysd-manager: init at 2.20.10
Date: Thu, 13 Aug 2026 02:11:14 +0000
Message-ID: <551594.rc3771873815@nixpkgs.nixlore.dev>
In-Reply-To: <551594.rc3770731931@nixpkgs.nixlore.dev>
References: <551594@nixpkgs.nixlore.dev> <551594.rc3770731931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551594#discussion_r3771873815
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      substituteInPlace "${conf_file}" "${service_file}" \
> +        --replace-quiet '{BUS_NAME}' 'io.github.plrigaux.SysDManager' \
> +        --replace-quiet '{DESTINATION}' 'io.github.plrigaux.SysDManager' \
> +        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
> +        --replace-quiet '{ENVIRONMENT}' "" \
> +        --replace-quiet '{EXECUTABLE}' "$out/bin/sysd-manager-proxy" \
> +        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
> +        --replace-quiet '{SERVICE_ID}' 'sysd-manager-proxy'

It's a hack I'm changing 2 files that doesn't have overlap and differents replaces
