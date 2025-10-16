From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-mlir: init at 0.4.0.dev20250920
Date: Thu, 16 Oct 2025 05:04:50 +0000
Message-ID: <444813.rc2434586983@nixpkgs.nixlore.dev>
In-Reply-To: <444813.rc2431133173@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev> <444813.rc2431133173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813#discussion_r2434586983
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-mlir/package.nix b/pkgs/by-name/tt/tt-mlir/package.nix

Not sure what to add to the advice already in the documentation – the ideal solution is to patch `tt-mlir` to support a newer version of Flatbuffers. We already package two versions of Flatbuffers, so another could be added vendored into the `tt-mlir` package tree or at the top level. The same applies to `protobuf_21`, `tt-metal`, and the overridden `llvmPackages.mlir` here, though in the case of the latter especially I don’t see why we can’t just backport the patch and enable the Python bindings in our main package.
