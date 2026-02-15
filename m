From: "Mr-Stoneman" <Mr-Stoneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sun, 15 Feb 2026 20:56:49 +0000
Message-ID: <489947.c3905174318@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3905174318
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get a specific version of the Nvidia driver you can also use
```nix
base = config.boot.kernelPackages.nvidiaPackages.mkDriver {
    version = "590.48.01";
    sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
    openSha256 = "sha256-hECHfguzwduEfPo5pCDjWE/MjtRDhINVr4b1awFdP44=";
    settingsSha256 = "sha256-4SfCWp3swUp+x+4cuIZ7SA5H7/NoizqgPJ6S9fm90fA=";
    persistencedSha256 = "";
};
```
__Caution__ per https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1021 the open version is broken and needs to be patched the closed source version complies for me without any additional patches on kernel 6.19.
