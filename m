From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Wed, 20 Aug 2025 02:28:28 +0000
Message-ID: <435004.rc2286827629@nixpkgs.nixlore.dev>
In-Reply-To: <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2286827629
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fio-plot/package.nix b/pkgs/by-name/fi/fio-plot/package.nix
> @@ -0,0 +1,6 @@
> +{
> +  python3Packages,
> +}:
> +(python3Packages.toPythonApplication python3Packages.fio_plot).overrideAttrs (old: {
> +  meta.mainProgram = "fio-plot";

You can check the output with `nix eval -f ./. fio-plot.meta`
```suggestion
  meta = old.meta // { mainProgram = "fio-plot"; };
```
