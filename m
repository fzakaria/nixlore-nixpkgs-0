From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-libclc: init at 22.1.8.3, use in mesa
Date: Fri, 07 Aug 2026 18:54:26 +0000
Message-ID: <549754.rc3738082315@nixpkgs.nixlore.dev>
In-Reply-To: <549754.rc3738071920@nixpkgs.nixlore.dev>
References: <549754@nixpkgs.nixlore.dev> <549754.rc3738071920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549754#discussion_r3738082315
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesa-libclc/package.nix b/pkgs/by-name/me/mesa-libclc/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  spirv-llvm-translator' = spirv-llvm-translator.override {
> +    inherit (llvmPackages_22) llvm;
> +  };
> +  tools = buildEnv {
> +    name = "mesa-libclc-tools";
> +    paths = [
> +      llvmPackages_22.clang-unwrapped
> +      llvmPackages_22.llvm

No, this is just a build-dep, the final output does not contain any LLVM.
