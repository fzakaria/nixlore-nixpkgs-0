From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aztfexport: init at 0.18.0
Date: Mon, 19 Jan 2026 08:55:17 +0000
Message-ID: <477376.rc2703821645@nixpkgs.nixlore.dev>
In-Reply-To: <477376.rc2664176297@nixpkgs.nixlore.dev>
References: <477376@nixpkgs.nixlore.dev> <477376.rc2664176297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477376#discussion_r2703821645
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/aztfexport/package.nix b/pkgs/by-name/az/aztfexport/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "aztfexport";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-j6WdQvbxmHOMEfCvnFDxr9ZNOZg0BIOC6u1nw+n3hA0=";
> +  };
> +
> +  vendorHash = "sha256-qb4/sUjtfw/USITTLSuB2fXWR2mAuAcvbawrNA/ilRo=";

> Building this with your suggestion as-is fails because `aztfexport --version` yields `dev`. I see that some [other](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cl/clusterlint/package.nix) Go [packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cl/cloak-pt/package.nix) force this via `ldflags` but that kind of defeats the point of the hook, doesn't it? 🤔

Not really, you do want `aztfexport --version` to display the correct version for the users, not only for the hook.
As you mentioned, it is very common to provide the version using `ldflags` when building go programs. Most often, this is what the upstream CI itself is doing.
