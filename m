From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nixpkgs-plugin-update: init from maintainer script
Date: Tue, 21 Oct 2025 10:25:56 +0000
Message-ID: <453943.rc2447624792@nixpkgs.nixlore.dev>
In-Reply-To: <453943.patch.00c40f106941@nixpkgs.nixlore.dev>
References: <453943@nixpkgs.nixlore.dev> <453943.patch.00c40f106941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453943#discussion_r2447624792
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -403,6 +396,7 @@ def add(self, args):
>  
>              autocommit = not args.no_commit
>              if autocommit:
> +                assert editor.nixpkgs_repo is not None

Let's avoid adding asserts to that script. I appreciate your effort to make this typed, but there is no way you can change something in there that affects runtime without breaking everything.
