From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Sun, 26 Oct 2025 12:58:53 +0000
Message-ID: <440226.rc2463786693@nixpkgs.nixlore.dev>
In-Reply-To: <440226.rc2462717097@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev> <440226.rc2462717097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#discussion_r2463786693
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -107,6 +107,7 @@
>  
>    # Linux Only Dependencies
>    linuxHeaders,
> +  systemd,

> Right, it was only added to support the `lib.meta.availableOn stdenv.hostPlatform systemd` availability check.

Ah sorry, of course the use of the `systemd` variable is right below it in the `availableOn stdenv.hostPlatform systemd` expression as you said.

> I'll leave it up to your judgment. As of the current release, `-DWITH_SYSTEMD` is likely harmless always enabled. I just don't know if this flag will enable other things in future releases.

In the Ceph code, they set `WITH_SYSTEMD=OFF` for the platforms that don't have systemd:

```
do_freebsd.sh:        -D WITH_SYSTEMD=OFF \
doc/dev/macos.rst:    -DWITH_SYSTEMD=OFF \
win32_build.sh:      -D WITH_MGR_DASHBOARD_FRONTEND=OFF -D WITH_SYSTEMD=OFF -D WITH_TESTS=ON \
```

So I think it makes perfect sense that we mimic that, as your PR does.
