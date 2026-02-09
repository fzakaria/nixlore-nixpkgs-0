From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 13:06:54 +0000
Message-ID: <488508.rc2782538348@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780556325@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780556325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2782538348
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -215,6 +215,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # 2. Hotfixes that we want to apply before they have reached a systemd branch
> +  #    we can use. If we come up with the fixes in Nixpkgs, they need to be
> +  #    reported upstream and the upstream issue needs to be linked in the
> +  #    commit message of the patch.
> +  #
> +  # Importantly, patches to improve usability, enable new features on NixOS or
> +  # add entirely new features to systemd are not allowed.
> +

> a silent success!

A potentially silent success but a visible and heavy maintenance burden. We did not come up with the idea of removing the patches because they're so easy to maintain and we hate usability. It is a considerable effort and I'm convinced alongside some other key systemd maintainers that dropping as many patches as possible is a valuable goal and will make NixOS more stable with faster updates and just generally better.

> For example, the systemctl edit message, a simple patch

0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch for example is a patch that we can likely upstream (because networkctl already has this behaviour). However, these kind of improvements should be done upstream first (and is indeed planned by @Ma27)

> it's not like those patches are needed to be added when hacking on systemd itself

Sure, maintainers could track which patches are purely cosmetic or usability focused and then only apply those that aren't. But that's one of the reasons why it's difficult to hack on systemd because you need to have a lot of (historical) context before you understand what's going on.
