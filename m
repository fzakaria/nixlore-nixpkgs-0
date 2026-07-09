From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localstack package improvements
Date: Thu, 09 Jul 2026 08:56:46 +0000
Message-ID: <464702.rc3550259738@nixpkgs.nixlore.dev>
In-Reply-To: <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
References: <464702@nixpkgs.nixlore.dev> <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464702#discussion_r3550259738
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -1,10 +1,14 @@
> [...]
> +  nix-update-script,
> +  python3Packages,
> +  testers,
> +  writableTmpDirAsHomeHook,
>  }:
>  
> -python3.pkgs.buildPythonApplication (finalAttrs: {
> +python3Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
This caused the CI failure.
