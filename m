From: "blueorignal" <blueorignal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.14-python-jose-3.5.0
Date: Fri, 13 Nov 2026 03:04:57 +0000
Message-ID: <587205.c6842561863@nixpkgs.nixlore.dev>
In-Reply-To: <587205@nixpkgs.nixlore.dev>
References: <587205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587205#issuecomment-6842561863
X-GitHub-Login: blueorignal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also on nixos:

system: `"x86_64-linux"`
host os: `Linux 7.3.3, NixOS, 26.11.20261111.d4f25a3 (Zokor)`
multi-user?: `yes`
sandbox: `no`

I traced the issue to `glances` which is an htop replacement. Removing this from my nixos config allowed the rebuild to succeed. As a work around:

1) Temporarily remove `glaces` (if installed) from your nixos configuration
2) If `glances` is not causing the issue on your system, you can identify wha is by running the following (making sure to change yoursystem to your hostname:
```
NIXPKGS_ALLOW_INSECURE=1 nix why-depends --impure \
  .#nixosConfigurations.yoursystem.config.system.build.toplevel \
  nixpkgs#python314Packages.python-jose
```
3) Use a replacement for `glances` such as `btop`
