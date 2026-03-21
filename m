From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moz-idb-edit: init at unstable-2025-10-13
Date: Sat, 21 Mar 2026 19:20:17 +0000
Message-ID: <501762.rc2970025778@nixpkgs.nixlore.dev>
In-Reply-To: <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
References: <501762@nixpkgs.nixlore.dev> <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501762#discussion_r2970025778
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moz-idb-edit/package.nix b/pkgs/by-name/mo/moz-idb-edit/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitLab,
> +}:
> +
> +python3Packages.buildPythonPackage {

ah, forgot one: standalone programs should be made with `buildPythonApplication`, cuz there's no need to expose its modules (at least since the author only promotes the CLI usage)
```suggestion
python3Packages.buildPythonApplication {
```
