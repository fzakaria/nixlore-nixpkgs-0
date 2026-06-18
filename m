From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terminal-notifier: replace binary fetch with build
Date: Thu, 18 Jun 2026 21:31:17 +0000
Message-ID: <529756.rc3438999448@nixpkgs.nixlore.dev>
In-Reply-To: <529756.patch.c192e48eb8df@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev> <529756.patch.c192e48eb8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756#discussion_r3438999448
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
> @@ -2,26 +2,32 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/alloy/terminal-notifier/releases/download/${version}/terminal-notifier-${version}.zip";
> -    sha256 = "0gi54v92hi1fkryxlz3k5s5d8h0s66cc57ds0vbm1m1qk3z4xhb0";
> -    stripRoot = false;
> +  src = fetchFromGitHub {
> +    owner = "julienXX";
> +    repo = "terminal-notifier";
> +    rev = version;

We can specify `tag` instead to use a slightly more efficient download method.

```suggestion
    tag = version;
```
