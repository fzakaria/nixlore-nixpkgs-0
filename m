From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_redumper:_709_=E2=86=92_720,_enable_on_Darwin?=
Date: Sun, 31 May 2026 18:47:25 +0000
Message-ID: <526210.rc3330747102@nixpkgs.nixlore.dev>
In-Reply-To: <526210.rc3330259637@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev> <526210.rc3330259637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210#discussion_r3330747102
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
> @@ -2,43 +2,56 @@
> [...]
>      "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
> -    "-DREDUMPER_CLANG_LINK_OPTIONS=" # overrides the '-static' default
> +    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
>    ];
>  
> +  doCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };

I noticed that official binaries from upstream report the version with the `b` prefix, while the Nix version does not (since we aren't including it in `DREDUMPER_VERSION_BUILD`):

```
./redumper-b720-macos-arm64/bin/redumper --version
redumper (build: b720)
```

```
./result/bin/redumper
redumper (build: 720)
```

Should we change this to match upstream?
