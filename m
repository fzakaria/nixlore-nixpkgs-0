From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckb: init at 0.202.0
Date: Fri, 15 Aug 2025 22:12:00 +0000
Message-ID: <430842.rc2279963803@nixpkgs.nixlore.dev>
In-Reply-To: <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
References: <430842@nixpkgs.nixlore.dev> <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430842#discussion_r2279963803
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckb/package.nix b/pkgs/by-name/ck/ckb/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  env.OPENSSL_NO_VENDOR = true;
> +  __darwinAllowLocalNetworking = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "The Nervos CKB is a public permissionless blockchain, and the layer 1 of Nervos network.";

This is minor, but blocking:

```suggestion
    description = "Public permissionless blockchain, and the layer 1 of Nervos network";
```

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> - Not start with the definite or an indefinite article.
> - Not start with the package name.
>   - More generally, it should not refer to the package name.
> - Not end with a period (or any punctuation for that matter).

In this case "the" is a definite article.

(Note, if needed you can include more detail and/or examples in `meta.longDescription`)
