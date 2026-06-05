From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-plus: fix build
Date: Fri, 05 Jun 2026 19:52:40 +0000
Message-ID: <524021.rc3365013940@nixpkgs.nixlore.dev>
In-Reply-To: <524021.rc3339437840@nixpkgs.nixlore.dev>
References: <524021@nixpkgs.nixlore.dev> <524021.rc3339437840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524021#discussion_r3365013940
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
> @@ -20,7 +18,24 @@ buildGoModule (finalAttrs: {
> [...]
> +    go mod edit -replace github.com/Psiphon-Labs/psiphon-tls=github.com/Psiphon-Labs/psiphon-tls@v0.0.0-20260429174135-190516348878
> +    if [ -n "$goModules" ]; then
> +      export GOPROXY="file://$goModules"
> +    fi
> +    #only built on windows
> +    rm wireguard/ipc/namedpipe/namedpipe_test.go
> +    go mod tidy
> +  '';

i am not sure if this is suitable for upstream. the upstream is for an older go version.
