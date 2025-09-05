From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: Link missing libfontconfig to fix font discovery
Date: Fri, 05 Sep 2025 13:58:49 +0000
Message-ID: <440428.rc2325182892@nixpkgs.nixlore.dev>
In-Reply-To: <440428.patch.86d1970821f9@nixpkgs.nixlore.dev>
References: <440428@nixpkgs.nixlore.dev> <440428.patch.86d1970821f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440428#discussion_r2325182892
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -82,6 +82,14 @@ let
> [...]
>      '';
> +
> +    postFixup = ''
> +      # Link missing libfontconfig to fix font discovery
> +      # https://github.com/warpdotdev/Warp/issues/5793
> +      patchelf \
> +        --add-needed libfontconfig.so.1 \
> +        $out/opt/warpdotdev/warp-terminal/warp

The patchelf command should verify the binary exists before attempting to patch it. Consider adding a check like `[ -f \"$out/opt/warpdotdev/warp-terminal/warp\" ]` to make the build more robust and provide clearer error messages if the expected binary location changes.
```suggestion
      if [ -f "$out/opt/warpdotdev/warp-terminal/warp" ]; then
        patchelf \
          --add-needed libfontconfig.so.1 \
          "$out/opt/warpdotdev/warp-terminal/warp"
      else
        echo "Error: warp binary not found at $out/opt/warpdotdev/warp-terminal/warp"
        exit 1
      fi
```
