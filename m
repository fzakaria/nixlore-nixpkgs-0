From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta: Failed to compile
Date: Tue, 11 Nov 2025 11:44:14 +0000
Message-ID: <447119.c3516487592@nixpkgs.nixlore.dev>
In-Reply-To: <447119@nixpkgs.nixlore.dev>
References: <447119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447119#issuecomment-3516487592
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it pass with the latest vulkan_beta driver?

```nix
hardware.nvidia = {
  package = config.boot.kernelPackages.nvidiaPackages.mkDriver rec {
    version = "580.94.06";
    persistencedVersion = "580.95.05";
    settingsVersion = "580.95.05";
    sha256_64bit = "sha256-UtOthZ5h/UN5dMSrO2MFwWktLRiW6LE5VR1yg04D/bE=";
    openSha256 = "sha256-mti+bJ1EyZnjAxdJtJQuyLWNKs7R+NJiBy1y+c2cqBQ=";
    settingsSha256 = "sha256-F2wmUEaRrpR1Vz0TQSwVK4Fv13f3J9NJLtBe4UP2f14=";
    persistencedSha256 = "sha256-QCwxXQfG/Pa7jSTBB0xD3lsIofcerAWWAHKvWjWGQtg=";
    url = "https://developer.nvidia.com/downloads/vulkan-beta-${lib.concatStrings (lib.splitVersion version)}-linux";
  };
};
```
