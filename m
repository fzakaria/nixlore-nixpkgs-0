From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_redumper:_709_=E2=86=92_720,_enable_on_Darwin?=
Date: Sun, 31 May 2026 13:11:54 +0000
Message-ID: <526210.rc3330259637@nixpkgs.nixlore.dev>
In-Reply-To: <526210.patch.88725dae678d@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev> <526210.patch.88725dae678d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210#discussion_r3330259637
X-GitHub-Login: keenanweaver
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

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "b(.*)"
    ];
  };
```

Since they tag with atypical versioning, have to use a custom flag for the script to parse it.
