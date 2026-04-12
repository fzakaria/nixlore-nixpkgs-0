From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazycommit: 1.4.0 -> 1.4.2
Date: Sun, 12 Apr 2026 13:41:29 +0000
Message-ID: <509035.rc3069535222@nixpkgs.nixlore.dev>
In-Reply-To: <509035.patch.d27ee91503f3@nixpkgs.nixlore.dev>
References: <509035@nixpkgs.nixlore.dev> <509035.patch.d27ee91503f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509035#discussion_r3069535222
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
> @@ -3,22 +3,28 @@
> [...]
> +    hash = "sha256-tS5jWucT4/1YRAXySUnElEkjaF2+Bl7O3taSzZf2NF0=";
>    };
>  
>    vendorHash = "sha256-4OPCUWXxsAnzxsqZPHhjvhxQQf5Knm7nGqrdjH4I4YY=";
>  
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +
> +  checkFlags = lib.optional stdenv.hostPlatform.isDarwin "-skip=^TestSetEndpoint_Validation$";

Would be nice to have a comment why test skipped.
