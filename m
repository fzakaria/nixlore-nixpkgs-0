From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware regression: MediaTek mt7921e WiFi broken
Date: Mon, 06 Oct 2025 04:41:57 +0000
Message-ID: <444538.c3369904584@nixpkgs.nixlore.dev>
In-Reply-To: <444538@nixpkgs.nixlore.dev>
References: <444538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444538#issuecomment-3369904584
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last known good commit for NixOS unstable is

```nix
let
   pkgs_old_fw_src = builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/c23193b943c6c689d70ee98ce3128239ed9e32d1.tar.gz";
      sha256 = "sha256-hLEO2TPj55KcUFUU1vgtHE9UEIOjRcH/4QbmfHNF820=";
   };

   pkgs_old_fw = import pkgs_old_fw_src {
      # … if configuration is needed
   };
```

You could also do this with any of the many pinning options… then you can overlay it into your current Nixpkgs with

```nix
final: prev: {
   inherit (pkgs_old_fw) linux-firmware;
}
```

Or you could find the old `src` in that commit using `overrideAttrs` & not download all of Nixpkgs, but I was lazy (but sometimes you need to `override` old input versions too when using old packages so pinning an old Nixpkgs can be useful when trying to overlay old stuff).
