From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Mon, 17 Aug 2026 21:49:08 +0000
Message-ID: <551898.rc3799065798@nixpkgs.nixlore.dev>
In-Reply-To: <551898.patch.83cb3b3209cb@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev> <551898.patch.83cb3b3209cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898#discussion_r3799065798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -41,8 +41,20 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
>    };
>  
> -  # https://github.com/google/or-tools/commit/7f29b27840436e19b6530d5c7f23eeadd819bd3e
> -  patches = [ ./pybind11.patch ];
> +  patches = [
> +    # https://github.com/google/or-tools/commit/7f29b27840436e19b6530d5c7f23eeadd819bd3e

- Is it merged in master (looks like yes)
- If so, add a comment like `TODO: remove when updating to the next release`
