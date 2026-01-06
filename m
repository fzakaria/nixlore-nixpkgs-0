From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glslang: modernize
Date: Tue, 06 Jan 2026 20:01:28 +0000
Message-ID: <477412.rc2666125766@nixpkgs.nixlore.dev>
In-Reply-To: <477412.patch.77ea24c32556@nixpkgs.nixlore.dev>
References: <477412@nixpkgs.nixlore.dev> <477412.patch.77ea24c32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477412#discussion_r2666125766
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
> @@ -2,72 +2,67 @@
> [...]
> +      description = "Khronos reference front-end for GLSL and ESSL";
> +      license = lib.licenses.asl20;
> +      platforms = lib.platforms.unix;
> +      maintainers = [ lib.maintainers.ralith ];
> +    };
> +  }
> +  // lib.optionalAttrs config.allowAliases {
> +    passthru = {

```suggestion
    ${if config.allowAliases then "passthru" else null} = {
```

You can do it this way to avoid the nasty reformatting, if you like.

Or this way:

```suggestion
    passthru = lib.optionalAttrs config.allowAliases {
```
