From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: intel-graphics-compiler
Date: Tue, 07 Oct 2025 21:59:20 +0000
Message-ID: <448304.c3378847443@nixpkgs.nixlore.dev>
In-Reply-To: <448304@nixpkgs.nixlore.dev>
References: <448304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448304#issuecomment-3378847443
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to figure out why my system was pulling this in, and how to work around it.
In my  case it got pulled in trough nixos-hardware.
This prevents it from being pulled in:
```nix
hardware.graphics.extraPackages = lib.mkForce (with pkgs; [
  intel-vaapi-driver  # VA-API driver for older Intel GPUs
  intel-media-driver  # VA-API driver for newer Intel GPUs (Broadwell+)
  vpl-gpu-rt          # Intel Video Processing Library
  # NOT including:
  # intel-compute-runtime (depends on intel-graphics-compiler - broken)
  # intel-ocl (also OpenCL related)
]);
```
