From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Tue, 07 Apr 2026 10:57:46 +0000
Message-ID: <506820.rc3044529812@nixpkgs.nixlore.dev>
In-Reply-To: <506820.patch.a735cae56797@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev> <506820.patch.a735cae56797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#discussion_r3044529812
X-GitHub-Login: Flakebi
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

For `-attv` to work, I needed to add rocprof-trace-decoder:
```
    for f in $out/bin/*; do
      wrapProgram "$f" --add-flags "--att-library-path ${lib.makeLibraryPath [ rocprof-trace-decoder ]}"
    done
```
