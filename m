From: "mzonski" <mzonski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 2.1.0 -> 3.0.1
Date: Sat, 25 Oct 2025 12:47:10 +0000
Message-ID: <455317.rc2462765714@nixpkgs.nixlore.dev>
In-Reply-To: <455317.rc2462688511@nixpkgs.nixlore.dev>
References: <455317@nixpkgs.nixlore.dev> <455317.rc2462688511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455317#discussion_r2462765714
X-GitHub-Login: mzonski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix b/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
> @@ -1,34 +0,0 @@
> [...]
> -  inherit version src;
> -  sourceRoot = "${src.name}/coolercontrol-liqctld";
> -  format = "pyproject";
> -
> -  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> -
> -  propagatedBuildInputs = with python3.pkgs; [
> -    liquidctl

I've applied the fix, please let me know if it looks good. It's working, but there's a conflict with the NVIDIA fix in #453147. Both PRs use similar build hooks, and if I wrap program in the `installPhase`, the fix from #453147 won't work properly. The safest approach is to wait until the NVIDIA fix is merged, then rebase this PR accordingly.

https://github.com/user-attachments/assets/c405853c-1fff-41d9-b4d0-3c611fd56fb0
