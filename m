From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-facter-modules: NVIDIA driver incorrectly added to initrd modules, causing build failure
Date: Mon, 30 Mar 2026 16:48:24 +0000
Message-ID: <485579.c4156531920@nixpkgs.nixlore.dev>
In-Reply-To: <485579@nixpkgs.nixlore.dev>
References: <485579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485579#issuecomment-4156531920
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current (kinda) workaround:

```nix
hardware.facter.detected.boot.graphics.kernelModules = lib.mkForce ["amdgpu"]; # my iGPU
```
