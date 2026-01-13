From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 18:47:29 +0000
Message-ID: <470035.rc2687645243@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2687645243
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
> @@ -0,0 +1,167 @@
> [...]
> +      rocm-comgr
> +      hsakmt
> +    ];
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "unified-runtime";
> +  inherit version;

version isn't used anyware else, why is it in a let expr?
```suggestion
  rocmtoolkit_joined = symlinkJoin {
    name = "rocm-merged";

    paths = with rocmPackages; [
      clr
      rocm-comgr
      hsakmt
    ];
  };
in
stdenv.mkDerivation (finalAttrs: {
  name = "unified-runtime";
  version = "0.12.0";
```
