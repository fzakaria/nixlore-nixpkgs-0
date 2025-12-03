From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] import-cargo-lock: improve performence for git fetching when allowBuiltinFetchGit=true
Date: Wed, 03 Dec 2025 03:54:30 +0000
Message-ID: <454440.rc2583536253@nixpkgs.nixlore.dev>
In-Reply-To: <454440.rc2452308796@nixpkgs.nixlore.dev>
References: <454440@nixpkgs.nixlore.dev> <454440.rc2452308796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454440#discussion_r2583536253
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -52,7 +53,7 @@ let
>          url = builtins.elemAt parts 0;
>          sha = builtins.elemAt parts 4;
>        }
> -      // lib.optionalAttrs (type != null) { inherit type value; };
> +      // lib.optionalAttrs (type != null) { inherit type value key; };

Good point. Fixed it.
