From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.18.29 -> 1.18.30
Date: Tue, 15 Sep 2026 17:59:43 +0000
Message-ID: <561612.c5685365986@nixpkgs.nixlore.dev>
In-Reply-To: <561612@nixpkgs.nixlore.dev>
References: <561612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561612#issuecomment-5685365986
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
          (final: prev: {
            opencode =
              let
                bun_1_3_13 = prev.bun.overrideAttrs (old: rec {
                  version = "1.3.13";
                  src = prev.fetchurl {
                    url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-${
                      {
                        "x86_64-linux" = "linux-x64-baseline";
                        "aarch64-linux" = "linux-aarch64";
                        "aarch64-darwin" = "darwin-aarch64";
                      }
                      .${final.system}
                    }.zip";
                    hash =
                      {
                        "x86_64-linux" = "sha256-nYokKSpwaAkCBdqsCloiP19pc29Sh+N7+I07QDHtx1A=";
                        "aarch64-linux" = "sha256-cLrkGzkIsKEg4eWMXIrzDnSvrjuNEbDT/djnh937SyI=";
                        "aarch64-darwin" = "sha256-VGfj9l26Umuf6pjwzOBO+vwMY+Fpcz7Ce4dqOtMtoZA=";
                      }
                      .${final.system};
                  };
                });
              in
              prev.opencode.override { bun = bun_1_3_13; };
          })

```

overlay for now
