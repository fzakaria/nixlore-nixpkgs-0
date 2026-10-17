From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: fix check with restricted listxattr
Date: Sat, 17 Oct 2026 00:14:52 +0000
Message-ID: <573977.rc4300433057@nixpkgs.nixlore.dev>
In-Reply-To: <573977.patch.9969a49144a7@nixpkgs.nixlore.dev>
References: <573977@nixpkgs.nixlore.dev> <573977.patch.9969a49144a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573977#discussion_r4300433057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -92,6 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    preCheck = ''
>      patchShebangs --build ../tests/*dir ../tests/*.sh
> +
> +    # Do not access xattrs
> +    substituteInPlace ../tests/test-units.sh \
> +        --replace-fail "mkcomposefs" "mkcomposefs --skip-xattrs"

```suggestion
      --replace-fail "mkcomposefs" "mkcomposefs --skip-xattrs"
```
