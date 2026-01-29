From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: Segmentation fault when running `connmanctl` interactively
Date: Thu, 29 Jan 2026 15:19:19 +0000
Message-ID: <480215.c3818355375@nixpkgs.nixlore.dev>
In-Reply-To: <480215@nixpkgs.nixlore.dev>
References: <480215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-3818355375
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the `ENOENT` errors, I narrowed down the issue to the following derivations (doing a bit of grepping to find the store paths and then using `nix derivation show "$store_path" | jq -r 'keys[]'`)

```
/nix/store/16yjgij5k1i9az7gp5md8bxxy19mz1b8-dbus-1.14.10.drv
/nix/store/7mm86k3jwahmfj3xpmcshgdcwyp4qx2h-readline-8.3p1.drv
/nix/store/b8z8mj3am97vbhrdfgc3rm3ii7zc8h6f-glib-2.86.3.drv
/nix/store/kj4r7rd7s7kqk97pzsnj1cvfxlnk1nlp-glibc-2.40-66.drv
/nix/store/mk3xr96jrkmnk438gaw7drchzylnvbq6-systemd-minimal-258.2.drv
/nix/store/pf4qbm4pklkqbd6g4sgwprvv4nx0j39w-ncurses-6.5.drv
/nix/store/sbis5w889f4ydbvk5zxnl78xshcjfagp-libcap-2.77.drv
/nix/store/x2wsl8y512kk5xb2xmxq8dhpwf7sdjww-pcre2-10.46.drv
```

Then I rebuilt all derivation with `nix-build` but connmanctl is still segfaulting.

~For example, `/nix/store/ikfv93xddmds911pnd4g03j2xgm5iv5m-glib-2.86.3/lib/` exists, but the `glibc-hwcaps` subdirectory connman is looking for does not.~ (Never mind this, I don't think the `ENOENT` is the problem because it looks like eventually it finds the libraries it needs)
