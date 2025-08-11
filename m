From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 14:15:22 +0000
Message-ID: <432632.rc2266914181@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266914181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    mkdir -p $out/share/jupyter/kernels/rust
> +    cat > $out/share/jupyter/kernels/rust/kernel.json << EOF
> +    {
> +      "argv": ["$out/bin/evcxr_jupyter", "--control_file", "{connection_file}"],
> +      "display_name": "Rust",
> +      "language": "rust",
> +      "interrupt_mode": "message"
> +    }

```suggestion
    {
      "argv": [
        "$out/bin/evcxr_jupyter",
        "--control_file",
        "{connection_file}"
      ],
      "display_name": "Rust",
      "language": "rust",
      "interrupt_mode": "message"
    }
```

One last nitpick.  This is formatted by `jq`.
