From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: config.system.build stucked at random: crng init done
Date: Mon, 16 Feb 2026 17:28:20 +0000
Message-ID: <479591.c3909703559@nixpkgs.nixlore.dev>
In-Reply-To: <479591@nixpkgs.nixlore.dev>
References: <479591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479591#issuecomment-3909703559
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem. I fixed it by adding:
```nix
imports = [
  (modulesPath + "/virtualisation/qemu-vm.nix")
];
virtualisation.qemu.options = [
  "-device virtio-rng-pci"
];
```

To my VM configuration

EDIT: It seems this fix only works for small disks
EDIT 2: It does eventually complete the cptofs command, but takes about 30min for just 32GB disk...
