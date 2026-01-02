From: "VincentVanlaer" <VincentVanlaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 02 Jan 2026 14:18:35 +0000
Message-ID: <452306.c3705433480@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3705433480
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the following derivation gives me the error. Swapping flang by gfortran produces the correct binary.

Reproducer
```nix
let
  unstable = fetchTarball {
    url = "https://github.com/nixos/nixpkgs/archive/c6245e83d836d0433170a16eb185cefe0572f8b8.tar.gz";
    sha256 = "1dvhyaddi7d4fkj63hns1xrdqcmyyq24y89k0cdwxs8s3619bx8v";
  };
  pkgs = import unstable { };
  pkgs-patched = import
    (pkgs.applyPatches
      {
        src = unstable;
        name = "update-flang";
        patches = [
          (
            builtins.fetchurl {
              url = "https://github.com/NixOS/nixpkgs/compare/177d9ea796371764c5938ac9d2c1ee884495cae2...e2d1358f1beaa0bae454b21036f9bdc940919488.patch";
              sha256 = "0fgmsh9yqwhiarqjs88prc1r7cf8rdpclbzrdr03sm4nqbyv989v";
            })
        ];
      })
    { };
in
pkgs.stdenvNoCC.mkDerivation {
  name = "hello";
  phases = [ "buildPhase" "installPhase" ];
  nativeBuildInputs = [ pkgs-patched.llvmPackages.flang ];

  buildPhase = /* bash */ ''
    cat >hello.f90 <<EOF
    program main
      write(*,*) "Hello world"
    end program main
    EOF
    flang -o hello hello.f90
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp hello $out/bin
  '';
}
```
