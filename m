From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdformat: init at 0.2.0
Date: Sun, 12 Apr 2026 19:31:48 +0000
Message-ID: <509234.rc3070061545@nixpkgs.nixlore.dev>
In-Reply-To: <509234.rc3070046572@nixpkgs.nixlore.dev>
References: <509234@nixpkgs.nixlore.dev> <509234.rc3070046572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509234#discussion_r3070061545
X-GitHub-Login: thiagokokada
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

Yes, there is, we could use the equivalent of `system()` in C++ instead. But this would change the program behavior, since we would need to handle shell failures. Another option would be using an equivalent of `shutil.which()` from Python, but this would also changing the error handling semantics, e.g., what happens if PATH searching fails?.

As downstreams I think we need to keep the difference between upstream as small as possible, this is why I decided to use this approach.
