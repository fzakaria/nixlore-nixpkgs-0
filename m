From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Thu, 30 Oct 2025 18:44:38 +0000
Message-ID: <454559.rc2479168948@nixpkgs.nixlore.dev>
In-Reply-To: <454559.patch.065def54ed70@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev> <454559.patch.065def54ed70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2479168948
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages }: with python3Packages; toPythonApplication acquire

Every such migration breaks the override interface for these packages - you won't be able to override anything else than `python3Packages` anymore. We are working on improvements for this, but I think at this time such a simple migration of these to by-name is not possible.
