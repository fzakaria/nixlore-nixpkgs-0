From: "CuSO4Deposit" <CuSO4Deposit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat: incorrect hash
Date: Fri, 26 Dec 2025 03:28:01 +0000
Message-ID: <472412.c3692002803@nixpkgs.nixlore.dev>
In-Reply-To: <472412@nixpkgs.nixlore.dev>
References: <472412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472412#issuecomment-3692002803
X-GitHub-Login: CuSO4Deposit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/442057#discussion_r2341681736, we have been using a non-existent timestamp and consuming the latest fallback of the AppImage on WayBack Machine, and it breaks since 2025-12-19 for a new capture. [The captures](https://web.archive.org/web/20250000000000*/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage).

This is a workaround, adding an overlay on nixpkgs with the correct wayback machine url.

```nix
                    nixpkgs.overlays = [
                      (_: super: {
                        wechat = super.wechat.overrideAttrs (_: {
                          src = super.fetchurl {
                            url = "https://web.archive.org/web/20251205145349/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
                            hash = "sha256-+r5Ebu40GVGG2m2lmCFQ/JkiDsN/u7XEtnLrB98602w=";
                          };
                        });
                      })
                    ];
```
