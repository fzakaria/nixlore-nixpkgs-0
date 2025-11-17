From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Mon, 17 Nov 2025 14:19:03 +0000
Message-ID: <445095.c3542081858@nixpkgs.nixlore.dev>
In-Reply-To: <445095@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#issuecomment-3542081858
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the commit 76a8ffa6d8d2f93b81d4e9be327a01cab1c893c0 from this PR breaks search path for `clang-scan-deps` which is needed for C++ modules support.

One-bash-command repro is below (PWD should be nixpkgs dir). It fails at 76a8ffa6d8d2f93b81d4e9be327a01cab1c893c0 but succeeds at the preceding commit bd0dd33de11c7905028f6521a54a8e99e8de4d94.

Not sure if that's supposed to work yet within nixpkgs infrastructure, I mean C++ modules support in general, but I've been successfully using nixpkgs for months to build a big software with C++ modules, and now it got broken for me (my CI follows `nixpkgs-unstable` branch, so I guess this PR reached it just now).
```bash
NIX_PATH=nixpkgs=$PWD nix build -L --impure --expr "$(cat <<'END'
let
  pkgs = import <nixpkgs> {};
  llvmPackages = pkgs.llvmPackages_21;
in llvmPackages.libcxxStdenv.mkDerivation {
  name = "test";
  src = pkgs.runCommand "src" {} ''
    mkdir $out
    ln -s ${pkgs.writeText "test.cppm" ''
      module;
      #include <utility>
      export module test_program;
      extern "C++" int main()
      {
        return 0;
      }
    ''} $out/test_program.cppm
    ln -s ${pkgs.writeText "CMakeLists.txt" ''
      cmake_minimum_required(VERSION 3.28.2)
      project(test_program)
      include(GNUInstallDirs)

      set(CMAKE_CXX_STANDARD 20)
      set(CMAKE_CXX_STANDARD_REQUIRED ON)

      add_executable(test_program)
      target_sources(test_program PRIVATE FILE_SET CXX_MODULES FILES
        test_program.cppm
      )

      install(TARGETS test_program)
    ''} $out/CMakeLists.txt
  '';
  nativeBuildInputs = [
    pkgs.cmake
    pkgs.ninja
    llvmPackages.clang-tools
  ];
}
END
)"
```
