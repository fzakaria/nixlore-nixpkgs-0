From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codecov-cli: fix bug due to wrong relaxed dependency
Date: Sun, 12 Jul 2026 07:36:29 +0000
Message-ID: <537826.rc3565884829@nixpkgs.nixlore.dev>
In-Reply-To: <537826.rc3551241480@nixpkgs.nixlore.dev>
References: <537826@nixpkgs.nixlore.dev> <537826.rc3551241480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537826#discussion_r3565884829
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
> @@ -3,6 +3,18 @@
> [...]
>    fetchFromGitHub,
>  }:
> +let
> +  # Due to bug:
> +  # https://github.com/codecov/codecov-cli/issues/721
> +  click_8_2 = python3Packages.click.overridePythonAttrs (old: rec {
> +    version = "8.2.1";
> +    src = python3Packages.fetchPypi {

I will integrate that, into one commit.

But how does it work? Does it need fetchPypi as function argument now?
