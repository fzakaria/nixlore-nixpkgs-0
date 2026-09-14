From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Mon, 14 Sep 2026 19:04:50 +0000
Message-ID: <481855.rc4008574656@nixpkgs.nixlore.dev>
In-Reply-To: <481855.rc4008165253@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.rc4008165253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r4008574656
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,180 @@
> [...]
> +                --dev /dev
> +                --bind "/nix" "/nix"
> +                --tmpfs "$HOME"
> +                --tmpfs /tmp
> +                --bind /bin /bin
> +                --bind /tmp /run/systemd
> +                --bind "$unit" "$unit"
> +            )

Not completely sure, it seems like some sort of common setup. It's probably possible to patch the tool upstream not to fail when the dir is not available. I agree that it's gross, it just felt like the cheaper way out since I'm not too familiar with the systemd codebase. But I suppose that combined with the comment above, upstream changes would be the way forward from here?

```
$ strace --trace=file systemd-analyze verify /etc/systemd/system/rtkit-daemon.service 2>&1 | grep /run/systemd
openat(AT_FDCWD, "/run/systemd/container", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
mkdirat(AT_FDCWD, "/run/systemd", 0755) = -1 EEXIST (File exists)
access("/run/systemd/system-environment-generators", F_OK) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/systemd/systemd-units-load", O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_PATH) = 10
newfstatat(AT_FDCWD, "/run/systemd/system", {st_mode=S_IFDIR|0755, st_size=40, ...}, 0) = 0
newfstatat(AT_FDCWD, "/run/systemd/system.attached", 0x7ffecb8b24d0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/systemd/system.control", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/systemd/system", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 10
openat(AT_FDCWD, "/run/systemd/system.attached", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)

```
