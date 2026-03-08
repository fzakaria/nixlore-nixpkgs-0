From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_19.virtualbox
Date: Sun, 08 Mar 2026 19:41:18 +0000
Message-ID: <491434.c4019851203@nixpkgs.nixlore.dev>
In-Reply-To: <491434@nixpkgs.nixlore.dev>
References: <491434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491434#issuecomment-4019851203
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an overlay you can apply to fix the build failure:

```nix
      (final: prev: {
        linuxKernel = prev.linuxKernel // {
          packages = prev.linuxKernel.packages // {
            linux_6_19 = prev.linuxKernel.packages.linux_6_19 // {
              virtualbox = prev.linuxKernel.packages.linux_6_19.virtualbox.overrideAttrs (oldAttrs: {
                patches = (oldAttrs.patches or []) ++ [
                  (final.fetchpatch {
                    url = "https://raw.githubusercontent.com/rpmfusion/VirtualBox-kmod/ec4795b376212b9361c2554c249886c62008c3f8/kernel-6.19.patch";
                    sha256 = "sha256-HhJ/2dnJQIXGv86Avlb42+gRzAgNx3eq81gfDwmqjeU=";
                    excludes = [
                      "vboxsf/**/*"
                      "vboxguest/**/*"
                    ];
                  })
                ];
              });
            };
          };
        };
      })
```
