From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 17:25:39 +0000
Message-ID: <470251.rc2616427030@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2616427030
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -294,7 +366,49 @@ def normalized_name(self) -> str:
> [...]
> +        return f"{tag_part}-unstable-{date_str}"
> +
> +    @staticmethod
> +    def _strip_tag_prefix(tag: str) -> str:
> +        version_pattern = re.compile(
> +            r"^[a-zA-Z-]*"  # Optional prefix (v, V, release-, etc.)
> +            r"(\d+(?:\.\d+)*"  # Major.minor.patch - at least one number
> +            r"(?:-[a-zA-Z]+\d*)?)"  # Optional: -alpha, -beta, -rc1

There is `packaging.version.parse`, which implements a lot of nice features for SemVer versions, like comparing based on the major version. You should use it, which would probably simplify the code a lot

https://packaging.pypa.io/en/stable/version.html#packaging.version.parse
