From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Tue, 23 Sep 2025 09:26:07 +0000
Message-ID: <444696.rc2371703487@nixpkgs.nixlore.dev>
In-Reply-To: <444696.patch.daaa0f2d902e@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev> <444696.patch.daaa0f2d902e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696#discussion_r2371703487
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -1,35 +1,38 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Allows a process to change its title (as displayed by system tools such as ps and top)";
>      homepage = "https://github.com/dvarrazzo/py-setproctitle";
> -    license = licenses.bsdOriginal;
> -    maintainers = with maintainers; [ exi ];
> +    changelog = "https://github.com/dvarrazzo/py-setproctitle/blob/version-${version}/HISTORY.rst";

Now that we use fetchFromGitHub let's use
```suggestion
    changelog = "https://github.com/dvarrazzo/py-setproctitle/blob/${src.tag}/HISTORY.rst";
```
which is less likely to break
