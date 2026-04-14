From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-niri: 1.3.0 -> 2.0.0
Date: Tue, 14 Apr 2026 11:53:43 +0000
Message-ID: <509329.rc3079216727@nixpkgs.nixlore.dev>
In-Reply-To: <509329.patch.dd407a5e58da@nixpkgs.nixlore.dev>
References: <509329@nixpkgs.nixlore.dev> <509329.patch.dd407a5e58da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509329#discussion_r3079216727
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-niri/package.nix b/pkgs/by-name/ii/iio-niri/package.nix
> @@ -1,31 +1,41 @@
> [...]
>    ];
>  
>    buildInputs = [
>      dbus
>    ];
>  
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd ${finalAttrs.pname} \

```suggestion
    installShellCompletion --cmd iio-niri \
```
do not refer to pname
