From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Python.gst-python: fixes, gst_all_1.gst-plugins-rs: disable broken test on Darwin
Date: Sat, 04 Oct 2025 09:18:56 +0000
Message-ID: <448371.rc2403871377@nixpkgs.nixlore.dev>
In-Reply-To: <448371.patch.3ea3a24f3e9a@nixpkgs.nixlore.dev>
References: <448371@nixpkgs.nixlore.dev> <448371.patch.3ea3a24f3e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448371#discussion_r2403871377
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -47,6 +47,13 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  # The analytics tests often timeout under load on Darwin (e.g. on Hydra), so remove them
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace testsuite/meson.build --replace-fail \

nit: I prefer comments closer to the action they describe as otherwise it is easy to lose what they refer to once more tests are added:

```suggestion
  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
  # The analytics tests often timeout under load on Darwin (e.g. on Hydra), so remove them
    substituteInPlace testsuite/meson.build --replace-fail \
```
