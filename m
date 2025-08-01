From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Fri, 01 Aug 2025 08:07:39 +0000
Message-ID: <429389.rc2247274903@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2247274903
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    "aarch64" = "aarch64-unknown-linux-gnu";
> +  };
> +
> +  clang = symlinkJoin {
> +    name = "clang";
> +    paths = [
> +      llvmPackages_21.llvm
> +      llvmPackages_21.clang

Might be best to have a common var for llvm rather than needing to change it in 4 different places in sync

```suggestion
  # specify llvm version
  llvmPackages = llvmPackages_21;
  llvmMajorVersion = lib.versions.major llvmPackages.llvm.version;
  arch = stdenv.hostPlatform.parsed.cpu.name;
  triplet = lib.getAttr arch {
    "x86_64" = "x86_64-unknown-linux-gnu";
    "aarch64" = "aarch64-unknown-linux-gnu";
  };

  clang = symlinkJoin {
    name = "clang";
    paths = [
      llvmPackages.llvm
      llvmPackages.clang
```

Also in nativeBuildInputs
