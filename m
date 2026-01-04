From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.paddle{ocr,x}: various improvements
Date: Sun, 04 Jan 2026 21:52:24 +0000
Message-ID: <475820.rc2659952582@nixpkgs.nixlore.dev>
In-Reply-To: <475820.patch.887946d26cc0@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev> <475820.patch.887946d26cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820#discussion_r2659952582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -1,34 +1,45 @@
> [...]
> +    hash = "sha256-797kmORvaBg/W31BnPgFJLzsLAzWHe+ABdNYtP7PQ4E=";
>    };
>  
> +  patches = [
> +    # From https://github.com/baidubce/bce-sdk-python/pull/15 . Upstream
> +    # doesn't seem to be responsive.
> +    (fetchpatch {
> +      url = "https://github.com/baidubce/bce-sdk-python/commit/4e5538e58bd330c609bc196b55f2936f8e8676ea.diff";

I've recently saw that such patches are often vendored now. Maybe that is a good alternative to excludes?
