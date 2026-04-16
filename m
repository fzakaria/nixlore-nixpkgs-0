From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 13:06:55 +0000
Message-ID: <510468.rc3093386796@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3091698313@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3091698313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3093386796
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -420,8 +471,21 @@ def prefetch(self, commit: str) -> str:
> [...]
>      def prefetch_github(self, ref: str) -> str:
> -        cmd = ["nix-prefetch-url", "--unpack", self.url(f"archive/{ref}.tar.gz")]
> +        quoted_ref = urllib.parse.quote(ref, safe="")
> +        safe_name = re.sub(r"[^A-Za-z0-9._+-]", "-", f"{self.repo}-{ref}.tar.gz")
> +        cmd = [
> +            "nix-prefetch-url",
> +            "--unpack",
> +            "--name",

Didn't even know about that so just kept using what i've always used. I can try that out, looks like it might simplify logic a little.
