From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 02 Mar 2026 02:06:04 +0000
Message-ID: <495515.rc2870198583@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2870198583
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      inherit (finalAttrs) version src;
> +      vendorHash = "sha256-tVIKTznnducPfATK151TpC3UV2U852TyclBTSgh/H6U=";
> +      patches = [ ./build-naive.patch ];
> +      postPatch = ''
> +        substituteInPlace cmd/build-naive/cmd_build.go \
> +          --replace-fail @gn@ ${lib.getExe gn} \
> +          --replace-fail @clang_base_path@ ${llvmCcAndBintools}
> +      '';

```suggestion
      patches = [
        (replaceVars ./build-naive.patch {
          gn = lib.getExe gn;
          clang_base_path = llvmCcAndBintools;
        })
      ];
```
