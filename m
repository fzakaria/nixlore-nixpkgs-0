From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 26 Feb 2026 11:21:08 +0000
Message-ID: <452306.rc2858460762@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2858460762
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -479,14 +479,96 @@ makeScopeWithSplicing' {
> [...]
> +      flang-wrapper = stdenv.mkDerivation {
> +        name = "flang-adapter-${self.flang-unwrapped.version}";
> +        inherit (self.flang-unwrapped) passthru meta;
> +
> +        buildCommand = ''
> +            mkdir -p $out/bin
> +            cat > $out/bin/flang-new <<'EOF'
> +            #!${stdenv.shell}

Would be a lot easier to read if this were a separate .sh file rather than all inline like this.
