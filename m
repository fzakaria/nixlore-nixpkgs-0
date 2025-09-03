From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 12:22:58 +0000
Message-ID: <435928.rc2318800053@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318800053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    protobuf
> +  ];
> +  postPatch = ''
> +    # https://github.com/NixOS/nixpkgs/pull/172150/
> +    substituteInPlace tango.pc.cmake \
> +        --replace-warn '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
> +  '';
> +  meta = {

```suggestion
stdenv.mkDerivation rec {
  pname = "tango-cpp";
  version = "10.1.0";

  src = fetchFromGitLab {
    owner = "tango-controls";
    repo = "cppTango";
    rev = version;
    fetchSubmodules = true;
    hash = "sha256-iZ+FJX4+igbnbz8/EFwPpnQcDOs2jTLXxVHD8LEicdA=";
  };

  nativeBuildInputs = [
    tango-idl
    cmake
    zeromq
    cppzmq
    omniorb
    openssl
    opentelemetry-cpp
    libjpeg
    grpc
    protobuf
  ];

  postPatch = ''
    substituteInPlace tango.pc.cmake \
        --replace-fail '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
  '';

  meta = {
```
please properly split libraries into buildInputs
