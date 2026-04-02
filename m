From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ufbt: init at 0.2.6
Date: Thu, 02 Apr 2026 12:00:06 +0000
Message-ID: <504844.rc3027625287@nixpkgs.nixlore.dev>
In-Reply-To: <504844.patch.dae51edc78c6@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev> <504844.patch.dae51edc78c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844#discussion_r3027625287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix b/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix
> @@ -0,0 +1,33 @@
> [...]
> +  inherit version;
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "flipperdevices";
> +    repo = "flipperzero-ufbt";
> +    rev = "v${version}";

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
  pname = "ufbt-unwrapped";
  inherit version;

  pyproject = true;

  src = fetchFromGitHub {
    owner = "flipperdevices";
    repo = "flipperzero-ufbt";
    rev = "v${finalAttrs.version}";
```
