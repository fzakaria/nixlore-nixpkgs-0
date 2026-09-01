From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lumen-browser: init at 0.9.9
Date: Tue, 01 Sep 2026 13:17:55 +0000
Message-ID: <558790.rc3904479918@nixpkgs.nixlore.dev>
In-Reply-To: <558790.patch.15865445448a@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev> <558790.patch.15865445448a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790#discussion_r3904479918
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumen-browser/package.nix b/pkgs/by-name/lu/lumen-browser/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Native browser for the Lumen ecosystem providing direct access to on-chain state and IPFS";
> +    homepage = "https://github.com/network-lumen/browser";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "lumen-browser";
> +  };

```suggestion
  meta = {
    description = "Native browser for the Lumen ecosystem providing direct access to on-chain state and IPFS";
    homepage = "https://github.com/network-lumen/browser";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "lumen-browser";
  };
```
We don't need most of `lib`, so we can just reference it when we need it.
