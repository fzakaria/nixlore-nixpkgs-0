From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Thu, 19 Nov 2026 15:21:47 +0000
Message-ID: <580909.rc4630832463@nixpkgs.nixlore.dev>
In-Reply-To: <580909.rc4629751823@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev> <580909.rc4629751823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#discussion_r4630832463
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/block-catch/package.nix b/pkgs/by-name/bl/block-catch/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    # The build-script tests compare the script's $HOME with NSHomeDirectory(), which follows
> +    # CFFIXED_USER_HOME.
> +    export CFFIXED_USER_HOME=$HOME
> +    TERM=dumb swift test --disable-sandbox --disable-xctest --disable-get-task-allow-entitlement \
> +      -j $NIX_BUILD_CORES \
> +      -Xswiftc -module-cache-path -Xswiftc "$NIX_BUILD_TOP/module-cache"
> +    runHook postCheck
> +  '';

https://github.com/NixOS/nixpkgs/issues/590495 is the issue for test-specific SwiftPM flags.
