From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 04:41:30 +0000
Message-ID: <488508.rc2780556325@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780556325
X-GitHub-Login: samueldr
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

Hooking a comment here for a subthread about:

> patches to improve usability [...] are not allowed.

Is there any plan to keep tabs on a possible future uptick in issues regarding what those usability patches helped with? For example, the `systemctl edit` message, a simple patch, but might seem like it's not useful, since no one is writing about the message (a silent success!) Meanwhile, *if* it's being useful, we'll only know once users start asking about it.

I personally think that it would be a great potential loss in usability, compared to the maintenance burden those *usually* look like they are.

And regarding one of the rationales behind dropping the patches (making it easier for NixOS users to hack on systemd itself), it's not like those patches are needed to be added when hacking on systemd itself, so dropping them won't change the behaviour in a meaningful manner in those situations. If they do, then they were not purely usability changes.
