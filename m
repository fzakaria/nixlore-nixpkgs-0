From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: WPS Spreadsheet (et) / Presentation (wpp) / PDF (wpspdf) cannot launch
Date: Sun, 16 Nov 2025 04:04:20 +0000
Message-ID: <459415.c3537652004@nixpkgs.nixlore.dev>
In-Reply-To: <459415@nixpkgs.nixlore.dev>
References: <459415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459415#issuecomment-3537652004
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After downgrading the WPS package to `12.1.0.17900` from `nixos-25.05`, all executables can be launched without issues.

In version 12.1.0.17900, the default mode is multi-module mode, while in verion 12.1.2.22571, the default mode is all-in-one mode, this should be the reason for the difference.

**What's more, for the newly generated configuration，since the `AppComponentMode` is not wrote into the configuration file unless changed the mode, `/nix/store/...-wpsoffice-cn/bin/{et/wpp/wpspdf}` cannot start properly in the default fusion mode in version 12.1.2.22571.**

---

I can't think of a better solution at the moment. **Maybe we should pass `/prometheus` parameters in the scripts when there is no configuration or no `AppComponentMode` in the configuration**?

/cc @Ninlives @Th0rgal @wineee @pokon548
