From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 09:05:05 +0000
Message-ID: <549249.rc3756595902@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.e7a14e616d14@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.e7a14e616d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3756595902
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qaul/package.nix b/pkgs/by-name/qa/qaul/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/qaul_ui";
> +
> +  inherit pubspecLock;
> +
> +  # Under __structuredAttrs, passAsFile leaves pubspecLockFilePath empty.
> +  preConfigure = ''
> +    export pubspecLockFilePath=${writeText "qaul-pubspec.lock" (builtins.toJSON pubspecLock)}

```suggestion
    export pubspecLockFilePath=${./pubspec.lock.json}
```
