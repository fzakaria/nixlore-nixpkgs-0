From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Mon, 22 Jun 2026 22:45:52 +0000
Message-ID: <532778.rc3455901161@nixpkgs.nixlore.dev>
In-Reply-To: <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev> <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#discussion_r3455901161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
> @@ -0,0 +1,28 @@
> [...]
> +  # shellcheck disable=SC2154
> +  if [ "$(@versionCompare@ "$version" "$metadataVersion")" != "=" ]; then
> +    echo "The '$pname' derivation has version '$version' but .dist-info/METADATA specifies version '$metadataVersion'."
> +    exit 1
> +  fi
> +}
> +
> +if [ -z "${dontUsePythonMetadataCheck-}" ]; then

```suggestion
if [ -z "${dontCheckPythonMetadata-}" ]; then
```
is more concise
