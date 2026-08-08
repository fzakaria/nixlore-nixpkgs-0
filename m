From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sat, 08 Aug 2026 20:08:21 +0000
Message-ID: <550244.rc3741513158@nixpkgs.nixlore.dev>
In-Reply-To: <550244@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3741513158
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath runtimePath}
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

I'm thinking maybe we should check we provide the right Python version:

```suggestion
  versionCheckProgramArg = "--version";
  
  installCheckPhase = ''
    runHook preInstallCheck

    # Verify the Python version matches what the source code requires
    requiredPythonVersion=$(grep -oP 'PYTHON_VERSION = "\K[^"]+' \
      packages/coding-agent/src/core/kernel/bootstrap.ts)
    actualVersion=$(${lib.getExe python311} -c 'import sys;print("%d.%d"%sys.version_info[:2])')
    if [ "$actualVersion" != "$requiredPythonVersion" ]; then
      echo "ERROR: prime-agent requires Python $requiredPythonVersion but $actualVersion provided"
      exit 1
    fi

    runHook postInstallCheck
  '';
```
