From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Sun, 03 Aug 2025 18:13:48 +0000
Message-ID: <429624.c3148610747@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3148610747
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a git bisect for my issue on the `release-25.05` branch and found the commit introducing my regression is:
```
commit c1dfcc906a143adb2a54aa133e6eb61b4fff912c (HEAD)
Author: K900 <me@0upti.me>
Date:   Mon May 26 10:47:26 2025 +0300

    linux_6_15: init at 6.15
    
    (cherry picked from commit a4eed1fa7941b174a6111c61ef3d41bbdfbbfd53)

 pkgs/os-specific/linux/kernel/kernels-org.json |  4 ++++
 pkgs/top-level/aliases.nix                     |  2 ++
 pkgs/top-level/linux-kernels.nix               | 11 ++++++++++-
 3 files changed, 16 insertions(+), 1 deletion(-)
```
So for me, it's because I'm using `linuxPackages_latest`, and the beta drivers work for `pkgs.linuxPackages_6_14`, but not `pkgs.linuxPackages_6_15`.
