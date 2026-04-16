From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 08:10:41 +0000
Message-ID: <510468.rc3091673960@nixpkgs.nixlore.dev>
In-Reply-To: <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3091673960
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -420,8 +471,21 @@ def prefetch(self, commit: str) -> str:
>              sha256 = self.prefetch_github(commit)
>          return sha256
>  
> +    def prefetch_tag(self, tag: str) -> str:
> +        if self.has_submodules():

Why tags are only fetched for plugins with submodules?
