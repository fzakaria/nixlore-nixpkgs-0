From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.19.1 -> 1.20.0
Date: Wed, 03 Dec 2025 02:42:29 +0000
Message-ID: <467242.c3604803564@nixpkgs.nixlore.dev>
In-Reply-To: <467242@nixpkgs.nixlore.dev>
References: <467242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467242#issuecomment-3604803564
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tried building yet but here's what I think about the patch phase.

This

https://github.com/NixOS/nixpkgs/blob/a087c2e9c9137f06662ddfce6ded18f8992ada3a/pkgs/by-name/on/onnx/package.nix#L59-L63

can be removed since it was dropped upstream in https://github.com/onnx/onnx/commit/143e27d2af4fd82a10596546d0246584deb7d7fa#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL572-L574.

This

https://github.com/NixOS/nixpkgs/blob/a087c2e9c9137f06662ddfce6ded18f8992ada3a/pkgs/by-name/on/onnx/package.nix#L65-L69

can probably be dropped since it's now https://github.com/onnx/onnx/blob/bca0315ff3e56bb5847509ca32fadb8d87f680e1/CMakeLists.txt#L490.

This

https://github.com/NixOS/nixpkgs/blob/a087c2e9c9137f06662ddfce6ded18f8992ada3a/pkgs/by-name/on/onnx/package.nix#L71-L84

needs to be updated to comment out just these two lines: https://github.com/onnx/onnx/blob/bca0315ff3e56bb5847509ca32fadb8d87f680e1/CMakeLists.txt#L446-L447.

This

https://github.com/NixOS/nixpkgs/blob/a087c2e9c9137f06662ddfce6ded18f8992ada3a/pkgs/by-name/on/onnx/package.nix#L86-L90

can probably be dropped since it's now https://github.com/onnx/onnx/blob/bca0315ff3e56bb5847509ca32fadb8d87f680e1/cmake/ONNXConfig.cmake.in.
