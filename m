From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: disable libcxx hardening flags
Date: Wed, 19 Nov 2025 19:50:46 +0000
Message-ID: <463199.c3554375767@nixpkgs.nixlore.dev>
In-Reply-To: <463199@nixpkgs.nixlore.dev>
References: <463199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463199#issuecomment-3554375767
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy The error is irrelevant to this PR. It occurs on current nixpkgs master without this PR, and is caused by incompatibility between Zig and CMake: https://github.com/ziglang/zig-bootstrap/issues/206

You can work around it as shown in my repro command: `hello-cpp.overrideAttrs { cmakeFlags = [ "-DCMAKE_CXX_LINKER_DEPFILE_SUPPORTED=OFF" ]; }`
