From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Mon, 13 Apr 2026 17:06:36 +0000
Message-ID: <506820.rc3074591624@nixpkgs.nixlore.dev>
In-Reply-To: <506820.rc3044529812@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev> <506820.rc3044529812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#discussion_r3074591624
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +  doCheck = false; # Requires GPU
> +
> +  postFixup = ''
> +    patchelf $out/lib/*.so \
> +      --add-rpath ${aqlprofile}/lib \
> +      --add-needed libhsa-amd-aqlprofile64.so
> +  '';
> +

Looks like only rocprofv3 actually accepts this flag, but otherwise good observation. I've added the flag, seems to work locally.
