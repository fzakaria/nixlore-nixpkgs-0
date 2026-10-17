From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: revert conditional updateScript declaration
Date: Sat, 17 Oct 2026 16:46:35 +0000
Message-ID: <575312.rc4303549782@nixpkgs.nixlore.dev>
In-Reply-To: <575312.patch.e11bf3a3efbe@nixpkgs.nixlore.dev>
References: <575312@nixpkgs.nixlore.dev> <575312.patch.e11bf3a3efbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575312#discussion_r4303549782
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -240,7 +240,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      "test-state-restore-fragmented"
>    ];
>  
> -  passthru = lib.optionalAttrs (!cudaSupport && !rocmSupport && !vulkanSupport) {
> +  passthru = {
>      updateScript = ./update.sh;
>    };

let's use the one-liner

```suggestion
  passthru.updateScript = ./update.sh;
```
