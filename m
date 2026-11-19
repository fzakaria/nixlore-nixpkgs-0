From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.etesync: fix compatibility with Peewee 4
Date: Thu, 19 Nov 2026 20:03:22 +0000
Message-ID: <590324.rc4634367076@nixpkgs.nixlore.dev>
In-Reply-To: <590324.patch.434642c30efa@nixpkgs.nixlore.dev>
References: <590324@nixpkgs.nixlore.dev> <590324.patch.434642c30efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590324#discussion_r4634367076
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
> @@ -34,6 +35,14 @@ buildPythonPackage rec {
>      hash = "sha256-8g9+mSLueJxLcTeWduv+ZWtnWRP+Uk8u5yLhue9OUZc=";
>    };
>  
> +  patches = [
> +    # Peewee 4 compatibility: https://github.com/etesync/etebase-py/pull/59
> +    (fetchpatch {
> +      url = "https://github.com/etesync/etebase-py/commit/fe8ff110424fc229f95d58be356f1306b2bc727c.patch";

For unmerged PRs we need to vendor the patch, as the commit could be garbage collected.
