From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ccls
Date: Tue, 07 Oct 2025 21:54:41 +0000
Message-ID: <449588.c3378837716@nixpkgs.nixlore.dev>
In-Reply-To: <449588@nixpkgs.nixlore.dev>
References: <449588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449588#issuecomment-3378837716
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's not CMake problem, even though it's is 3.8 in CMakeLists.txt, with this overrideAttrs it builds fine
ccls.overrideAttrs { clang = pkgs.llvmPackages_19.clang; nativeBuildInputs = with pkgs; [ cmake llvmPackages_19.llvm.dev ]; buildInputs = with pkgs.llvmPackages_19; [ libclang llvm rapidjson ]; }
llvm19 is the default in 25.05
and with llvm20 it fails to build
