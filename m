From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: fix secp256k1 lib name change
Date: Mon, 15 Dec 2025 22:04:21 +0000
Message-ID: <427999.rc2621014447@nixpkgs.nixlore.dev>
In-Reply-To: <427999.patch.25a7503305fc@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev> <427999.patch.25a7503305fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999#discussion_r2621014447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
> @@ -76,14 +76,19 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    in
> +    ''
> +      substituteInPlace setup.py \
> +        --replace-fail "(share_dir" '("share"'
> +      substituteInPlace electroncash/secp256k1.py \
> +        --replace-fail "${libsecp256k1_name}" "${secp256k1}/lib/libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}"
> +      substituteInPlace contrib/requirements/requirements.txt \
> +        --replace-fail "python-dateutil<2.9" "python-dateutil<2.10"

```suggestion
        --replace-fail "python-dateutil<2.9" "python-dateutil"
```
