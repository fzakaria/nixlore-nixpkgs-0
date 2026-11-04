From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentofu, terraform: refactor, use finalAttrs pattern
Date: Wed, 04 Nov 2026 08:40:58 +0000
Message-ID: <582657.rc4465429699@nixpkgs.nixlore.dev>
In-Reply-To: <582657.rc4465382564@nixpkgs.nixlore.dev>
References: <582657@nixpkgs.nixlore.dev> <582657.rc4465382564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582657#discussion_r4465429699
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
> @@ -5,203 +5,170 @@
> [...]
> +buildGo127Module (finalAttrs: {
> +  pname = "terraform";
> +  version = "1.17.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = "terraform";
> +    rev = "v${finalAttrs.version}";

Only going to do finalAttrs and the plugin refactor in this PR.
