From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/intel-npu: Intel NPU module is not imported
Date: Fri, 19 Dec 2025 09:51:40 +0000
Message-ID: <470638.c3674347470@nixpkgs.nixlore.dev>
In-Reply-To: <470638@nixpkgs.nixlore.dev>
References: <470638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470638#issuecomment-3674347470
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the missing import of intel-npu in the generated hardware-configuration.nix for temporary workaround:
```nix
...
  imports =
    [ (modulesPath + "/hardware/cpu/intel-npu.nix")
      (modulesPath + "/installer/scan/not-detected.nix")
    ];
...
```
PR for the fix is ready for review.
