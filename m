From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages.rbtrace: fix riscv64-linux build
Date: Tue, 22 Sep 2026 07:12:06 +0000
Message-ID: <565242.rc4069227338@nixpkgs.nixlore.dev>
In-Reply-To: <565242.patch.479c2cf64fe0@nixpkgs.nixlore.dev>
References: <565242@nixpkgs.nixlore.dev> <565242.patch.479c2cf64fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565242#discussion_r4069227338
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
> @@ -67,45 +70,56 @@ let
> [...]
> +        // lib.optionalAttrs stdenv.hostPlatform.isRiscV64 {
> +          # protoc-bin-vendored ships no riscv64 protoc
> +          postPatch = ''
> +            substituteInPlace $cargoDepsCopy/source-*/glaz-proto-*/build.rs \
> +              --replace-fail 'protoc_bin_vendored::protoc_bin_path()?' \
> +                'std::path::PathBuf::from(std::env::var("PROTOC")?)'
> +          '';
> +          PROTOC = "${protobuf}/bin/protoc";

```suggestion
          PROTOC = lib.getExe' buildPackages.protobuf "protoc";
```

Could this use `buildPackages.protobuf` instead? protoc is executed during the build, so `protobuf` may select the host-platform (not build-platform) package and break cross-compilation. This also matches the existing nixpkgs pattern for Rust packages using protoc.
