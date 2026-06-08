From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 13:38:42 +0000
Message-ID: <525997.rc3373622182@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373014222@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373014222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373622182
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    hash = "sha256-6lubcdqK5tm5pecnkID+xdiClvTyxKYQelFOUIwRb1o=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo
> +    rustc
> +    rustPlatform.cargoSetupHook
> +    pkgs.protobuf # for protoc and WKT includes

Arf, dropping pkgs here would actually break the build: in a buildPythonPackage scope, the plain protobuf argument resolves to python3Packages.protobuf (the Python library), not the C++ toolchain package that provides protoc.

Using pkgs.protobuf explicitly is a correct pattern for this situation — see e.g. rerun-sdk and jaxlib in nixpkgs for precedent. I've added a comment to the code to make the intent clear.
