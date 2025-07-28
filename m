From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Mon, 28 Jul 2025 15:55:33 +0000
Message-ID: <428306.c3127898844@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3127898844
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can review sending the patch upstream too, FYI

These patches are intended to make Flang buildable in Nix and fix issues previously encountered in PR [#391942](https://github.com/NixOS/nixpkgs/pull/391942), particularly with mlir-tblgen being overridden due to MLIRConfig.cmake redefining the target. This breaks sandboxed and out-of-tree builds by making CMake ignore explicitly passed MLIR_TABLEGEN_EXE.

The dummy IMPORTED targets prevent such redefinitions and fix the resulting broken ninja paths.

Thanks for pointing it out — I hadn’t seriously considered sending this upstream before, but I’ll go ahead and submit a patch to LLVM shortly.
