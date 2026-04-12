From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdformat: init at 0.2.0
Date: Sun, 12 Apr 2026 19:27:00 +0000
Message-ID: <509234.rc3070056349@nixpkgs.nixlore.dev>
In-Reply-To: <509234.rc3070046572@nixpkgs.nixlore.dev>
References: <509234@nixpkgs.nixlore.dev> <509234.rc3070046572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509234#discussion_r3070056349
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdformat/remove-hardcoded-lsblk-path.diff b/pkgs/by-name/sd/sdformat/remove-hardcoded-lsblk-path.diff
> @@ -0,0 +1,39 @@
> [...]
> + {
> + 	int res = EINVAL; // By default assume the given path is not a suitable device.
> +-	char cmd[64] = "/usr/bin/lsblk -dnr -oTYPE,HOTPLUG,PHY-SEC ";
> +-	strncpy(&cmd[43], path, sizeof(cmd) - 43);
> ++	const char cmdPrefix[] = LSBLK_PATH " -dnr -oTYPE,HOTPLUG,PHY-SEC ";
> ++	char cmd[sizeof(cmdPrefix) + PATH_MAX];
> ++	memcpy(cmd, cmdPrefix, sizeof(cmdPrefix) - 1);
> ++	strncpy(&cmd[sizeof(cmdPrefix) - 1], path, sizeof(cmd) - sizeof(cmdPrefix));

I wonder if there is no better way to deal with it.
Something like a "search in PATH" like the Bash shell does, but for C++.
