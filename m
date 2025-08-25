From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.shader-slang.slang-language-extension: init at 2.0.1
Date: Mon, 25 Aug 2025 20:12:52 +0000
Message-ID: <436862.rc2299024557@nixpkgs.nixlore.dev>
In-Reply-To: <436862.patch.974b2de7dc8f@nixpkgs.nixlore.dev>
References: <436862@nixpkgs.nixlore.dev> <436862.patch.974b2de7dc8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436862#discussion_r2299024557
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix b/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +          name = "darwin-arm64";
> +          files = [
> +            "lib/libslang.dylib"
> +            "lib/libslang-glsl-module.dylib"
> +            "bin/slangd"
> +          ];
> +        };
> +      };

Just pull the extensions and make a mapping of the host to the path. Then immediately index it. 

You optional was just wrong, and would have created an incorrect package on unsupported platforms. This makes a nice loud error. 
```suggestion
            # https://github.com/shader-slang/slang-vscode-extension/blob/v2.0.1/build_scripts/build-package.sh#L40-L43
      name = {
        "x86_64-linux" = "linux-x64";
        "aarch64-linux" = "linux-arm64";
        "x86_64-darwin" = "darwin-x64";
        "aarch64-darwin" = "darwin-arm64";
      }.${stdenv.hostPlatform.system};

      files = [
        "lib/libslang${stdenv.hostPlatform.extensions.library}"
        "lib/libslang-glsl-module${stdenv.hostPlatform.extensions.library}"
        "bin/slangd${stdenv.hostPlatform.extensions.executable}"
      ];
```
