From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: make name optional
Date: Tue, 07 Oct 2025 19:56:46 +0000
Message-ID: <447526.rc2411746412@nixpkgs.nixlore.dev>
In-Reply-To: <447526.patch.19f546749c67@nixpkgs.nixlore.dev>
References: <447526@nixpkgs.nixlore.dev> <447526.patch.19f546749c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447526#discussion_r2411746412
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -17,7 +17,9 @@ in
>  
>  lib.makeOverridable (
>    {
> -    name,
> +    name ? "${pname}-${version}",
> +    pname ? null,
> +    version ? null,

```suggestion
    name ? lib.throwIf (pname == null || version == null)
      "buildEnv: expect arguments 'pname' and 'version' or 'name'"
      "${pname}-${version}",
    pname ? null,
    version ? null,
```
