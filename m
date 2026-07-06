From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: add option for passing env
Date: Mon, 06 Jul 2026 16:45:13 +0000
Message-ID: <538774.rc3530596119@nixpkgs.nixlore.dev>
In-Reply-To: <538774.rc3527406959@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev> <538774.rc3527406959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774#discussion_r3530596119
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -390,6 +397,7 @@ in
>                  imageSize
>                  sectorSize
>                  finalPartitions
> +                env
>                  ;
>                inherit fileSystems definitionsDirectory mkfsEnv;

@RadxaYuntian 

`mkfsEnv` and `env` are separate things. They are concatenated for this reason.

If you read the code:

 `mkfsEnv = mkfsOptionsToEnv cfg.mkfsOptions`

```nix
  mkfsOptionsToEnv =
    opts:
    lib.mapAttrs' (fsType: options: {
      name = "SYSTEMD_REPART_MKFS_OPTIONS_${lib.toUpper fsType}";
      value = builtins.concatStringsSep " " options;
    }) opts;
```

I mean, I'd be in favour of not doing this mapAttrs thing, and just having the user fully specify the systemd variables, instead of generating them with `mapAttrs`. Less code to maintain, less magic. But I also do not see an issue concatenating them the way the PR does at the moment.

Additionally, if we were to drop `mkfsEnv` in favor of making the user specify only `env` and construct the above themselves, this would be a more invasive and less minimal change than I intended.

Perhaps I'm missing something? Let me know!
