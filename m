From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-09-21
Date: Fri, 03 Oct 2025 18:09:36 +0000
Message-ID: <444862.c3366730973@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862#issuecomment-3366730973
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `qt5.qtdeclarative` is failing for x86_64-darwin because of https://github.com/llvm/llvm-project/issues/74070, which https://codereview.qt-project.org/c/qt/qtdeclarative/+/354847 works around for qt6, and we could probably backport it to qt5. (edit:) Here you go: https://github.com/NixOS/nixpkgs/pull/448633

- [`stdenvBootstrapTools.aarch64-apple-darwin.build`](https://hydra.nixos.org/build/308137528/nixlog/1/tail) is failing on this assertion https://github.com/llvm/llvm-project/blob/llvmorg-21.1.1/llvm/test/lit.cfg.py#L597-L600

  ```
           assert "arm64" in config.host_triple or "x86_64" in config.host_triple
  ```

  because we call it `aarch64`, but only while building bootstrap tools, which is wrong. Possible fix ~~pending testing~~: https://github.com/NixOS/nixpkgs/pull/448523

- `stdenvBootstrapTools.x86_64-apple-darwin.test` is "broken by" https://github.com/NixOS/nixpkgs/pull/420382 where we set an absolute `CLANG_RESOURCE_DIR`, which breaks the bootstrap tools by trying to refer to (effectively) `clang.cc.lib`, which i have no clue about. Possible fix ~~pending testing~~ (edit:) tested thanks to the nix-community builder: https://github.com/NixOS/nixpkgs/pull/448523, although the same fix should happen somewhere during darwin stdenv bootstrap
