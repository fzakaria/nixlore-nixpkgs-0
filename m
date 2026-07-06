From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Mon, 06 Jul 2026 04:27:44 +0000
Message-ID: <532778.rc3526410620@nixpkgs.nixlore.dev>
In-Reply-To: <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev> <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#discussion_r3526410620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # chethat both versions can be parsed
> +  @pythonWithPackaging@ -c "from packaging.version import Version; from sys import argv; Version(argv[1]); Version(argv[2])" "$derivationVersion" "$metadataVersion"
> +
> +  if @pythonWithPackaging@ -c "from packaging.version import Version; from sys import argv, exit; exit(Version(argv[1]) == Version(argv[2]))" "$derivationVersion" "$metadataVersion"; then
> +    echo "The '$derivationPname' derivation has version '$derivationVersion' but .dist-info/METADATA specifies version '$metadataVersion'."
> +    echo "This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}."
> +    echo "Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version."

@mweinelt How do you like this language?
