From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.1.0 -> 1.2.0-unstable-595.58.03
Date: Fri, 24 Apr 2026 00:11:17 +0000
Message-ID: <498407.rc3134682575@nixpkgs.nixlore.dev>
In-Reply-To: <498407.rc3134541464@nixpkgs.nixlore.dev>
References: <498407@nixpkgs.nixlore.dev> <498407.rc3134541464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498407#discussion_r3134682575
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
> @@ -1,38 +1,152 @@
> [...]
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-RZIi1V3hcwZdaI84Nd0YSQOjDng9/ZDg7aqfTL7GJIU=";
> -    fetchSubmodules = true;
> +  version = finalAttrs.passthru._version;
> +  pyproject = true;
> +
> +  passthru = {
> +    nvibrantVersion = "1.2.0";

i wrote it that way because the alternative is even uglier...
```nix
{
  pname = "nvibrant";
  version = "${finalAttrs.passthru.nvibrantVersion}-unstable-${finalAttrs.passthru.latestDriverVersion}";
  pyproject = true;
}
```
