From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 07:23:06 +0000
Message-ID: <527771.rc3354221341@nixpkgs.nixlore.dev>
In-Reply-To: <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3354221341
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -0,0 +1,83 @@
> [...]
> +git checkout master
> +git worktree add ../systemd-changes systemd-changes
> +```
> +
> +4. Apply this patch to your master checkout of Nixpkgs so that all tests use
> +   the systemd package from the newly created worktree. This allows you to only
> +   rebuild the systemd package itself without having to build all the other
> +   packages that depend on systemd.

While a powerful tool, i am not super excited about the idea of mixing systemd versions here. Systemd has multiple variants, and mismatching those can cause funny oversights.

Imagine the following scenario: systemd makes udev rule checking more strict, but systemdMinimal is never changed, meaning now-broken udev rules that may be present on a default system would still pass udevCheckHook but fail if built with the correct systemd properly. 

Packages linking against systemd (e.g. systemd varlink stuff pulling `systemdLibs`, or things that depend on systemd CLI tools) would also be built aginst a different systemd than the running version. This ideally shouldn't cause issues (i believe other distros don't always rebuild the world on systemd update), but i wouldn't want to bet on that either.

Suggesting this approach universally may do more harm than good...
