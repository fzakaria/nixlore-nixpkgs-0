From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Tue, 01 Sep 2026 21:30:32 +0000
Message-ID: <552696.rc3908613777@nixpkgs.nixlore.dev>
In-Reply-To: <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3908613777
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/dirsearch-native.nix b/pkgs/development/python-modules/dirsearch/dirsearch-native.nix
> @@ -0,0 +1,47 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      sourceRoot
> +      ;
> +    hash = "sha256-5LgxxVknZXMYkh9ozuUx0UGfDeuU2dzFy7nLPhlrvJs=";

(Suggestion) I would suggest to add an update script that would update both hashes at the same time. Otherwise your package will drift (and since `passthru` and `optional-dependencies` are not evaled in CI, you will see periodic breakages).
