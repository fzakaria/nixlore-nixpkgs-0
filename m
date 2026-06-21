From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 21 Jun 2026 06:04:10 +0000
Message-ID: <533625.rc3447984972@nixpkgs.nixlore.dev>
In-Reply-To: <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3447984972
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  passthru.tests.version = runCommand "${finalAttrs.pname}-test" { } ''
> +    output=$(${finalAttrs.finalPackage}/bin/brv --version 2>&1 || true)
> +    echo "$output" | grep -q "${finalAttrs.version}" || {
> +      echo "FAIL: version mismatch. Got: $output"
> +      exit 1
> +    }
> +    touch $out
> +  '';

After switching to our own wrapper, we can simply use `versionCheckHook`.

```
  nativeInstallCheckInputs = [  versionCheckHook ];
  doInstallCheck = true;
```
