From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Thu, 04 Sep 2025 05:44:48 +0000
Message-ID: <439700.c3251994354@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3251994354
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd argue that this should go into boot.loader.loadDeviceTree, since this isn't strictly tied to UEFI, does that sound good to you? 

We have generic-extlinux-compatible module in nixos, using boot.loader.loadDeviceTree replace boot.loader.generic-extlinux-compatible.useGenerationDeviceTree. This will involve more tree-wide change. But it sounds good to me.

> while I agree that some boot loaders have the capability of doing this, I am against this for a few reasons:

There is an option [boot.loader.grub.copyKernels ](https://search.nixos.org/options?channel=25.05&show=boot.loader.grub.copyKernels&query=copyKernel) meets the need. Implemention in https://github.com/NixOS/nixpkgs/pull/403746 will also respect copyKernels when setting deviceTree blob.
```
    my $json_text = read_file("$path/boot.json");
    my $data = decode_json($json_text);
    my $devicetree;
    if (exists $data->{"org.nixos.grub"} && exists $data->{"org.nixos.grub"}->{devicetree}) {
        $devicetree = $data->{"org.nixos.grub"}->{devicetree};
    }
    my $fdtfile = defined $devicetree ? copyToKernelsDir(Cwd::abs_path("$devicetree")) : undef;
```
