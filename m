From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rememory: init at 0.0.7
Date: Wed, 18 Mar 2026 17:08:55 +0000
Message-ID: <489136.rc2954971596@nixpkgs.nixlore.dev>
In-Reply-To: <489136.patch.e079dd013513@nixpkgs.nixlore.dev>
References: <489136@nixpkgs.nixlore.dev> <489136.patch.e079dd013513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489136#discussion_r2954971596
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rememory/package.nix b/pkgs/by-name/re/rememory/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://eljojo.github.io/rememory";
> +    description = "Tool that encrypts files and splits the decryption key among trusted friends using Shamir's Secret Sharing";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rixxc ];

```suggestion
    mainProgram = "rememory";
    maintainers = with lib.maintainers; [ rixxc ];
```

This is required for using `nix run` or for some features in search.nixos.org (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes).
