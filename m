From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: 1.20.0 -> 1.22.0, opentelemetry-proto: 1.5.0 -> 1.7.0
Date: Sat, 13 Sep 2025 10:11:44 +0000
Message-ID: <440194.rc2346313423@nixpkgs.nixlore.dev>
In-Reply-To: <440194.patch.1fb65454b1f8@nixpkgs.nixlore.dev>
References: <440194@nixpkgs.nixlore.dev> <440194.patch.1fb65454b1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440194#discussion_r2346313423
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -85,11 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ];
>  
> -  postInstall = ''
> -    substituteInPlace $out/lib/cmake/opentelemetry-cpp/opentelemetry-cpp*-target.cmake \
> -      --replace-quiet "\''${_IMPORT_PREFIX}/include" "$dev/include"
> -  '';
> -

Why was this removed? 
This seems to break stuff that depends on `opentelemetry-cpp.dev`, as the INTERFACE_INCLUDE_DIRECTORIES will have a reference to `${_IMPORT_PREFIX}`, which points to `$out`, not `$dev`; so the path doesn't exist by the time it's used as a depencency.

(eg in `$dev/lib/cmake/opentelemetry-cpp/opentelemetry-cpp-exporters_otlp_grpc-target.cmake`:
```
set_target_properties(opentelemetry-cpp::otlp_grpc_client PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
  INTERFACE_LINK_LIBRARIES "opentelemetry-cpp::sdk;opentelemetry-cpp::common"
)
```
