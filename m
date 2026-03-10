From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: default to 64KB page size on ppc64 and add overridable `pageSizeKiB`
Date: Tue, 10 Mar 2026 05:27:02 +0000
Message-ID: <498442.c4028787977@nixpkgs.nixlore.dev>
In-Reply-To: <498442@nixpkgs.nixlore.dev>
References: <498442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498442#issuecomment-4028787977
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: Debian defaults to 4K page size:

```
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer)> lsb_release -d
Description:	Debian GNU/Linux forky/sid
puna@Yubel ~/D/nixpkgs (wip/ppc64-installer)> getconf PAGESIZE
4096
```

…and so does Adelié:

https://git.adelielinux.org/adelie/packages/-/blob/8fa4afa76d2c5a639c1a1e95180a22ea7742b41c/system/easy-kernel/config-ppc64#L544

…and we do too:

https://github.com/NixOS/nixpkgs/blob/f3a45b4564c37b5b753139c65540d70de312b3bc/pkgs/os-specific/linux/kernel/common-config.nix#L1578-L1581

What system are you testing this on?

---

Higher `with-lg-page` seems to work on systems with lower `PAGESIZE`, but might result in worse performance. I'm not sure if there's a way a nice way of auto-determining the target linux config's page size in our situation. Could maybe introduce a dependency on `linux.configfile` and grep it for some page size setting, but that might not be a *great* idea I think…

Raising the setting to 16 prolly makes sense for better compatibility. Maybe some kind of input to the derivation that allows manual control over the page size would be nice though, so this default could be overridden by users that want to check abit more conveniently what kind of impact this has?
