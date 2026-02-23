From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Mon, 23 Feb 2026 16:49:33 +0000
Message-ID: <489829.rc2841923564@nixpkgs.nixlore.dev>
In-Reply-To: <489829.patch.9063a6744378@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.patch.9063a6744378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2841923564
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +        // lib.optionalAttrs pythonSupport {
> +          exclude-regex = "test_fast_clustering_py";
> +        }
> +      );
> +    in
> +    ''
> +      runHook preCheck
> +      ctest ${ctestArgs}

```suggestion
      ctest ${
        lib.cli.toCommandLineShellGNU { } {
          output-on-failure = true;
        } // lib.optionalAttrs pythonSupport {
          exclude-regex = 'test_faster_cluster_py";
        }
      }
```

We can do this inline.
