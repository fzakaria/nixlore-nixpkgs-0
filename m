From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.shader-slang.slang-language-extension: init at 2.0.1
Date: Mon, 25 Aug 2025 20:13:34 +0000
Message-ID: <436862.rc2299025860@nixpkgs.nixlore.dev>
In-Reply-To: <436862.patch.974b2de7dc8f@nixpkgs.nixlore.dev>
References: <436862@nixpkgs.nixlore.dev> <436862.patch.974b2de7dc8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436862#discussion_r2299025860
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix b/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      ++ (
> +        if builtins.hasAttr stdenv.system binaries then
> +          with binaries.${stdenv.system};
> +          [ "mkdir -p $bin/${name}" ] ++ (map (path: "cp ${shader-slang}/${path} $bin/${name}/") files)
> +        else
> +          [ ]
> +      )
> +    );

Continuing from above. 
```suggestion
    lib.concatLines [
        "bin=$out/share/vscode/extensions/shader-slang.slang-language-extension/server/bin"
        "rm -r $bin"
       ("mkdir -p $bin/${name}" ] ++ (map (path: "cp ${shader-slang}/${path} $bin/${name}/") files))
     ];
```
