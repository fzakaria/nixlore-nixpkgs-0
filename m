From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better NVIDIA defaults
Date: Tue, 24 Nov 2026 22:13:05 +0000
Message-ID: <498195.c7145953785@nixpkgs.nixlore.dev>
In-Reply-To: <498195@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195#issuecomment-7145953785
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to set up a specialisation to try out Nouveau, and was getting errors because facter forces the proprietary module. I had to set this as a workaround :

```nix
hardware.facter.detected.boot.graphics.kernelModules = lib.mkForce [ "nouveau" ];
```

From what I understand, this is because facter, upon generating the report, detected that the `nvidia` module was loaded, thus when imported into the config, wants to automatically load it. But this breaks when you wanna use nouveau instead, and the fix isn't really obvious.

Is this in scope of this PR?
