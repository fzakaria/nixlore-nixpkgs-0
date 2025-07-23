From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 23 Jul 2025 21:03:10 +0000
Message-ID: <427528.rc2226684030@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.abb06beb97f1@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.abb06beb97f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2226684030
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch b/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch
> @@ -0,0 +1,96 @@
> [...]
> + 		return NULL;
> + 	}
> +
> ++	/* Set the client socket owner group to "wpa_supplicant"
> ++	 * and ensure group and user permissions are the same */
> ++	struct group *grp = getgrnam("wpa_supplicant");
> ++	if (grp != NULL) {
> ++		lchown(ctrl->local.sun_path, -1, grp->gr_gid);

Shouldn’t the socket be owned by the creating user and group by default?

Not doing this would avoid having to hard‐code the `wpa_supplicant` group name.

Changing permissions however makes sense in my opinion considering the umask.
