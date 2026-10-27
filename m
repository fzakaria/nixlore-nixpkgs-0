From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setproctitle: convert to finalAttrs, clean up tests
Date: Tue, 27 Oct 2026 08:12:54 +0000
Message-ID: <578072.rc4386339895@nixpkgs.nixlore.dev>
In-Reply-To: <578072.rc4383867323@nixpkgs.nixlore.dev>
References: <578072@nixpkgs.nixlore.dev> <578072.rc4383867323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578072#discussion_r4386339895
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -8,15 +8,16 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "setproctitle";
>    version = "1.3.8";
>    pyproject = true;
> +  __structuredAttrs = true;

I didn't realise that, I should then clean up other PRs as well. Thanks.
