From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: document more options
Date: Mon, 10 Aug 2026 13:43:05 +0000
Message-ID: <551094.rc3750029165@nixpkgs.nixlore.dev>
In-Reply-To: <551094.patch.11024d54fcec@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev> <551094.patch.11024d54fcec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094#discussion_r3750029165
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -469,6 +521,16 @@ let
>        '';
>      };
>  
> +    android_sdk.accept_license = mkOption {

this breaks the NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE 

this code:

```nix
config.android_sdk.accept_license or (
  builtins.getEnv "NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE" == "1"
  || builtins.getEnv "UPDATE_NIX_ATTR_PATH" == "androidenv.test-suite"
)
```

The `or` only triggers on missing attributes. Not on `false`
