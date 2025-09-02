From: "psi4j" <psi4j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.7.1 -> 0.8.0
Date: Tue, 02 Sep 2025 02:18:25 +0000
Message-ID: <439320.c3243580350@nixpkgs.nixlore.dev>
In-Reply-To: <439320@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320#issuecomment-3243580350
X-GitHub-Login: psi4j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jficz 

I've just released **v0.8.0** which completely removes the system-sleep scripts and implements sleep/resume detection the proper way.

## Changes in v0.8.0
- Removed `system-sleep/` directory entirely
- Sleep/resume now handled via D-Bus monitoring of `systemd-logind` signals
- No root privileges or system scripts needed
- Follows systemd best practices

The new implementation uses `zbus` to monitor PrepareForSleep signals directly, which is the systemd-recommended approach instead of system-sleep hacks.

**Release**: https://github.com/psi4j/sunsetr/releases/tag/v0.8.0

Thanks for the feedback for how to implement this properly. The packaging should be much cleaner now without any sleep hook handling needed.

@DoctorDalek1963 Sorry for the trouble here. If you ever have any issues downstream, please feel free to let me know and I'll address it asap. Thanks again for maintaining our official package for the Nix community.
