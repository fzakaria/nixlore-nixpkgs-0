From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix tests issues
Date: Sun, 28 Sep 2025 08:04:09 +0000
Message-ID: <446589.rc2384937061@nixpkgs.nixlore.dev>
In-Reply-To: <446589.rc2384387255@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev> <446589.rc2384387255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384937061
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -72,8 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-JN4GVx5rBfNBLaMpLcKgyd+CyNDafz85BXUcfg5kDXQ=";
>    };
>  
> +  patches = [ ./fix-ldb-modules-path.patch ];

The common pattern used elsewhere is this:


```suggestion
  patches = [
    (replaceVars ./fix-ldb-modules-path.patch {
      inherit ldb;
      out = null; # will be replaced in postPatch
    })
  ];
```

And then do the `substituteInPlace` in postPatch only for `@out@`.
