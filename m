From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Sun, 08 Mar 2026 12:13:32 +0000
Message-ID: <491148.rc2901751134@nixpkgs.nixlore.dev>
In-Reply-To: <491148.rc2900682904@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.rc2900682904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2901751134
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    maintainers = with lib.maintainers; [ dstremur ];
> +    license = lib.licenses.unfree;
> +    # LLR links against gwnum.a which is part of the proprietary gwnum library,
> +    # making the resulting binary unfree even though the LLR source code itself
> +    # may have different licensing terms.
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "llr";

I tried but `llr -v` only prints `4.0.7`, making the check fail. 
I don't think changing the version number to fix this is appropriate.
