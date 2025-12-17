From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: libressl.nc -> netcat
Date: Wed, 17 Dec 2025 06:55:40 +0000
Message-ID: <470191.c3663932714@nixpkgs.nixlore.dev>
In-Reply-To: <470191@nixpkgs.nixlore.dev>
References: <470191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470191#issuecomment-3663932714
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libvirtd NixOS module use both `libressl.nc` https://github.com/NixOS/nixpkgs/blob/2aab7bbad25463dc7bf10411ee23229040368d28/nixos/modules/virtualisation/libvirtd.nix#L423-L428 and `netcat` https://github.com/NixOS/nixpkgs/blob/2aab7bbad25463dc7bf10411ee23229040368d28/nixos/modules/virtualisation/libvirtd.nix#L552-L555

When `virtualisation.libvirtd.enable = true`, the system closure will have 2 redundant libressl-4.2.1-nc:

```
$ nix-store --query --requisites /run/current-system | grep '\-nc$'
/nix/store/1mcayh9rmxmjcbmm6swkkyr59rjl66vc-libressl-4.2.1-nc
/nix/store/x1vmfpisbd494yykmvjkhvh3dplsnjhg-libressl-4.2.1-nc
```
