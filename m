From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sysd-manager: init at 2.20.10
Date: Wed, 12 Aug 2026 22:13:44 +0000
Message-ID: <551594.rc3770731931@nixpkgs.nixlore.dev>
In-Reply-To: <551594.patch.3cdd5c16d501@nixpkgs.nixlore.dev>
References: <551594@nixpkgs.nixlore.dev> <551594.patch.3cdd5c16d501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551594#discussion_r3770731931
X-GitHub-Login: coolcuber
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

```suggestion
        --replace-fail '{BUS_NAME}' 'io.github.plrigaux.SysDManager' \
        --replace-fail '{DESTINATION}' 'io.github.plrigaux.SysDManager' \
        --replace-fail '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
        --replace-fail '{ENVIRONMENT}' "" \
        --replace-fail '{EXECUTABLE}' "$out/bin/sysd-manager-proxy" \
        --replace-fail '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
        --replace-fail '{SERVICE_ID}' 'sysd-manager-proxy'
```
In general, things like these shouldn't be failing, and we should know when they do.
