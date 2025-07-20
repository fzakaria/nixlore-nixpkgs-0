From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ffmpy: unbreak build with uv-build >=0.8.0
Date: Sun, 20 Jul 2025 21:48:53 +0000
Message-ID: <426347.rc2217973824@nixpkgs.nixlore.dev>
In-Reply-To: <426347.patch.b72bcc3aa55a@nixpkgs.nixlore.dev>
References: <426347@nixpkgs.nixlore.dev> <426347.patch.b72bcc3aa55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426347#discussion_r2217973824
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -24,22 +24,28 @@ buildPythonPackage rec {
> [...]
> -        'executable: str = "${ffmpeg-headless}/bin/ffmpeg",'
> +  postPatch =
> +    ''
> +      # default to store ffmpeg
> +      substituteInPlace ffmpy/ffmpy.py \
> +        --replace-fail \
> +          'executable: str = "ffmpeg",' \
> +          'executable: str = "${ffmpeg-headless}/bin/ffmpeg",'

```suggestion
          'executable: str = "${lib.getExe ffmpeg-headless}",'
```
nit
