From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: fix startup crash with GraalVM >= 25.1
Date: Thu, 20 Aug 2026 16:26:55 +0000
Message-ID: <554730.rc3823420844@nixpkgs.nixlore.dev>
In-Reply-To: <554730.patch.e858b8e7ca52@nixpkgs.nixlore.dev>
References: <554730@nixpkgs.nixlore.dev> <554730.patch.e858b8e7ca52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554730#discussion_r3823420844
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clj-kondo/package.nix b/pkgs/by-name/cl/clj-kondo/package.nix
> @@ -16,8 +17,17 @@ buildGraalvmNativeImage (finalAttrs: {
> [...]
> +    # startup. Register it explicitly. Remove once a release carrying
> +    # https://github.com/clj-kondo/clj-kondo/pull/2949 is packaged.
> +    "--features=InitAtBuildTimeFeature"
>    ];
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

`--version` is the default value, not really needed.
Otherwise LGTM
