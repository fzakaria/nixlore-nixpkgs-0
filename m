From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Sat, 21 Feb 2026 17:33:05 +0000
Message-ID: <488508.rc2836393254@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780556325@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780556325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2836393254
X-GitHub-Login: Ma27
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

>  it's not like those patches are needed to be added when hacking on systemd itself,

Even though the thread is resolved, I'd like to expand on this a little more: mkosi (an image builder, but also what you usually use to hack on systemd) is now in a stage where you can run this on NixOS itself and the systemd is getting closer to no longer have patches on top, so you're very close to the codebase you're working on being exactly the codebase running on NixoS.

One plan @nikstur and I had was to implement native Nix(OS) support in mkosi which would allow to have a completely nixos-native development experience. On one of the last ASGs, systemd expressed interest in expanding their test-coverage over more distros and with all of that in place NixOS would be a candidate for that.

Now, one might argue that these patches can be ignored for the development part, but the argument here is pretty much that any kind of behavioral change introduces risk of subtle differences which IMHO defeats the whole idea.
