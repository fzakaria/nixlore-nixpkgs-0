From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Mon, 02 Nov 2026 08:18:38 +0000
Message-ID: <570566.rc4440160919@nixpkgs.nixlore.dev>
In-Reply-To: <570566.patch.a78cfb76617d@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev> <570566.patch.a78cfb76617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#discussion_r4440160919
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -131,19 +102,23 @@ let
> [...]
> -      cp ${securityWrapper source}/bin/security-wrapper "$wrapperDir/${program}"
> +      : > "$metaWrapperDir/${program}"
>  
>        # Prevent races
> -      chmod 0000 "$wrapperDir/${program}"
> -      chown ${owner}:${group} "$wrapperDir/${program}"
> +      chmod 0000 "$metaWrapperDir/${program}"
> +      chown ${owner}:${group} "$metaWrapperDir/${program}"

```suggestion
      install -Dm0000 -o ${owner} -g ${group} /dev/null "$metaWrapperDir/${program}"
```
FYI
