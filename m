From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 12:37:06 +0000
Message-ID: <432632.rc2266598025@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266598025
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    if [ ! -x "$out/bin/evcxr_jupyter" ]; then
> +      echo "Error: evcxr_jupyter binary not found or not executable at $out/bin/evcxr_jupyter"
> +      ls -la $out/bin/
> +      exit 1
> +    fi
> +
> +    echo "evcxr_jupyter binary found at $out/bin/evcxr_jupyter"
> +  '';

```suggestion
  # Create a kernel.json file manually with the exact binary path
  postInstall = ''
    mkdir -p $out/share/jupyter/kernels/rust
    cat > $out/share/jupyter/kernels/rust/kernel.json << EOF
    {
      "argv": ["$out/bin/evcxr_jupyter", "--control_file", "{connection_file}"],
      "display_name": "Rust",
      "language": "rust",
      "interrupt_mode": "message"
    }
    EOF
  '';

  # Verify the binary exists and is executable
  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    if [ ! -x "$out/bin/evcxr_jupyter" ]; then
      exit 1
    fi

    runHook postInstallCheck
  '';
```
Move executable assertion to `installCheckPhase`.
