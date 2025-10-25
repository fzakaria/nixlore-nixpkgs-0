From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 25 Oct 2025 19:06:08 +0000
Message-ID: <430267.c3447386548@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3447386548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer interested in continuing this PR, as it seems likely that uboot asahi should stay vendored downstream for the foreseeable future. 

To anyone interested in running upstream uboot on their own configurations, here is the derivation needed (do note that you'll also have to modify your n-a-s distribution since this removes the `"u-boot-nodtb.bin.gz"` output (or you can add it back into this derivation).

```nix
 ubootAppleM1 = buildUBoot {
    defconfig = "apple_m1_defconfig";
    # Enlarges font at boot screen
    extraConfig = ''
      CONFIG_VIDEO_FONT_4X6=n
      CONFIG_VIDEO_FONT_8X16=n
      CONFIG_VIDEO_FONT_SUN12X22=n
      CONFIG_VIDEO_FONT_16X32=y
    '';
    extraMeta.platforms = [ "aarch64-linux" ];
    filesToInstall = [ "u-boot-nodtb.bin" ];
  };

```
