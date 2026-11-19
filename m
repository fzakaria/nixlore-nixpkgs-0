From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Thu, 19 Nov 2026 13:59:12 +0000
Message-ID: <580909.rc4629751823@nixpkgs.nixlore.dev>
In-Reply-To: <580909.patch.b8e4c72032e3@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev> <580909.patch.b8e4c72032e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#discussion_r4629751823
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

```suggestion
  preCheck = ''
    # The build-script tests compare the script's $HOME with NSHomeDirectory(), which follows
    # CFFIXED_USER_HOME.
    export CFFIXED_USER_HOME=$HOME
    appendToVar swiftpmFlags --disable-get-task-allow-entitlement
  '';
```

We arguably should have an extra set of flags for testing, but it hasn’t come up until now. I’ll open an issue to track adding support for test-specific flags.

The reason why it’s failing to build for the tests even with `open-apple-macros` is SwiftPM still needs all the flags set up in the hook, but they’re not being added. While you could also include the part of the hook that sets up the flags, it’s easier to append the additional flag and rely on the hook.
