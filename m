From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxpython_4_3: init at 4.3.2, kicad: use wxwidgets_3_3
Date: Thu, 15 Oct 2026 16:16:09 +0000
Message-ID: <573953.rc4285471628@nixpkgs.nixlore.dev>
In-Reply-To: <573953.rc4283005397@nixpkgs.nixlore.dev>
References: <573953@nixpkgs.nixlore.dev> <573953.rc4283005397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953#discussion_r4285471628
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.3.nix b/pkgs/development/python-modules/wxpython/4.3.nix
> @@ -0,0 +1,161 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "wxpython";
> +  version = "4.3.2";
> +  pyproject = false;
> +
> +  src = fetchPypi {

That was was tested and it fails - Python distribution is not my strong side (feel free to correct/help out!) so I asked and the LLM explains it like this why it does not work:

> The git tag does not contain the generated bindings. `sip/cpp` and `sip/gen` only have a README there, and `ext/wxWidgets` is a submodule.
> 
> So building from GitHub needs the full `dox etg sip` codegen, which needs `sip >= 6.17`  (we have `6.16.1`). The PyPI sdist ships the generated bindings, which is why it's used  here.
