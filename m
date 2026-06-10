From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blesh: build from source
Date: Wed, 10 Jun 2026 14:51:34 +0000
Message-ID: <530376.rc3389304664@nixpkgs.nixlore.dev>
In-Reply-To: <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev> <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376#discussion_r3389304664
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
> @@ -1,36 +1,56 @@
> [...]
> -    runHook preInstall
> +  # Fix the cache invalidation not working; see
> +  # https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4641313131
> +  postPatch = ''
> +    substituteInPlace ble.pp \
> +      --replace-fail \
> +        'local ver=''${BLE_VERSINFO[0]}.''${BLE_VERSINFO[1]}' \
> +        'local ver=$BLE_VERSION'

where is `BLE_VERSION` set? 👀
