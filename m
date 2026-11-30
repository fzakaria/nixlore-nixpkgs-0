From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: anytype-heart
Date: Mon, 30 Nov 2026 19:22:32 +0000
Message-ID: <595725.c7289288907@nixpkgs.nixlore.dev>
In-Reply-To: <595725@nixpkgs.nixlore.dev>
References: <595725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595725#issuecomment-7289288907
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, already tracked here: #594545. In the meantime, you can fix it locally with:

```
      nixpkgs.overlays = [
        (final: prev: {
          tantivy-go = prev.tantivy-go.overrideAttrs (oa: {
            nativeBuildInputs = oa.nativeBuildInputs ++ [ pkgs.llvmPackages.llvm ];

            postInstall = ''
              llvm-objcopy --remove-section=.llvmbc --remove-section=.llvmcmd $out/lib/libtantivy_go.a
            '';
          });
        })
      ];
```
