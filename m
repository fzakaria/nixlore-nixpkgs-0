From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202505 -> 202508
Date: Fri, 05 Sep 2025 20:20:33 +0000
Message-ID: <435889.rc2325977241@nixpkgs.nixlore.dev>
In-Reply-To: <435889.patch.6df082c53730@nixpkgs.nixlore.dev>
References: <435889@nixpkgs.nixlore.dev> <435889.patch.6df082c53730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435889#discussion_r2325977241
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -53,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
> -      })
> +      # # https://github.com/tianocore/edk2/pull/5658
> +      # (fetchpatch {
> +      #   name = "fix-cross-compilation-antlr-dlg.patch";
> +      #   url = "https://github.com/tianocore/edk2/commit/a34ff4a8f69a7b8a52b9b299153a8fac702c7df1.patch";
> +      #   hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
> +      # })

Related comment from the unmerged PR that no longer applies:

> We don't need that. A few years ago I updated the build system so it should be possible to just use the standard variables CC and CXX. e.g.:
> 
> ```
> CC=aarch64-linux-gnu-gcc CXX=aaarch64-linux-gnu-g++ make -C BaseTools
> ```

I guess this works if we rely on make not trying to rebuild those binaries. Not the nicest user experience if you have a configured cross environment but this works as a work-around for nixpkgs.

_Originally posted by @Mic92 in https://github.com/tianocore/edk2/issues/11127#issuecomment-2969561404_
