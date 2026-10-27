From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:14:53 +0000
Message-ID: <518105.rc4393636126@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393636126
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  installShellFiles,
> +}:
> +
> +let
> +  version = "1.143.0";
> +

Update to 1.155.0, along with the `srcs` hashes.

`version` should also live in the derivation and be used in the URLs (see L32-34 and L36-38). Right now it's only a label: nothing ties it to the downloaded binaries, and `overrideAttrs { version = …; }` can't work.


```suggestion
```
