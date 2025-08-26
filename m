From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.shader-slang.slang-language-extension: init at 2.0.1
Date: Tue, 26 Aug 2025 13:02:58 +0000
Message-ID: <436862.rc2300925370@nixpkgs.nixlore.dev>
In-Reply-To: <436862.rc2300265703@nixpkgs.nixlore.dev>
References: <436862@nixpkgs.nixlore.dev> <436862.rc2300265703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436862#discussion_r2300925370
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix b/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    lib.concatLines (
> +      [
> +        "bin=$out/share/vscode/extensions/shader-slang.slang-language-extension/server/bin"
> +        "rm -r $bin" # `bin/darwin-arm64` is present by default for some reason.
> +        "mkdir -p $bin/${target}"
> +      ]
> +      # https://github.com/shader-slang/slang-vscode-extension/blob/v2.0.1/build_scripts/build-package.sh#L40-L43
> +      ++ (map (path: "cp ${shader-slang}/${path} $bin/${target}/") [

@niklaskorz Good point; I changed it to use symlinks just now and it seems to work fine.
