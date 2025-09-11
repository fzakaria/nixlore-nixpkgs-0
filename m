From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 16:34:33 +0000
Message-ID: <442049.rc2341707968@nixpkgs.nixlore.dev>
In-Reply-To: <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2341707968
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +python312Packages.buildPythonPackage {
> +  version = "0.2.2";
> +  pname = "audiomatch";
> +  format = "wheel";
> +  src = builtins.fetchurl {
> +    url = "https://files.pythonhosted.org/packages/3b/ae/0386e70df1ebfd27962c395dc1ac2f19c0c93d9536c098ee1178a714bb05/audiomatch-0.2.2-cp38-cp38-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_12_x86_64.manylinux2010_x86_64.whl";
> +    sha256 = "1fjjzpgng19alv4q5kqqx2vc40vc2v4mrjrf1hrslhc7ni1xlkn7";

no matter the fetcher, the hash attr should be named `hash` and populated from Nix build error (`nix-build -A PACKAGE_IN_QUESTION.src`)
