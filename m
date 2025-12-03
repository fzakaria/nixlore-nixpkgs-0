From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: migrate to by-name
Date: Wed, 03 Dec 2025 23:20:32 +0000
Message-ID: <467640.rc2586912725@nixpkgs.nixlore.dev>
In-Reply-To: <467640.patch.eff08feb684a@nixpkgs.nixlore.dev>
References: <467640@nixpkgs.nixlore.dev> <467640.patch.eff08feb684a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467640#discussion_r2586912725
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
> @@ -1,29 +1,22 @@
> [...]
>    version = "0.6.13";
>    # The source distribution does not build because of missing files.
>    format = "wheel";
>  
>    src = fetchPypi {
>      inherit version format;
> -    python = "py3";
>      pname = "cmakelang";

The `python` attribute was removed from `fetchPypi`, but it's necessary for wheel format fetches. Without it, fetchPypi may not correctly construct the download URL for the platform-specific wheel. Add back `python = "py3";` to ensure the correct wheel is fetched.
```suggestion
    pname = "cmakelang";
    python = "py3";
```
