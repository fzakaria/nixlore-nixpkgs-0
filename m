From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Tue, 10 Mar 2026 11:19:20 +0000
Message-ID: <498169.c4030649319@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4030649319
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After taking another look at `journalctl -b0` and looking some stuff up, I think my `systemd-tmpfiles` might have a problem.

`SYSTEMD_LOG_LEVEL=debug systemd-tmpfiles --create` reports:
```
Running create action for entry L /run/opengl-driver
Detected unsafe path transition / (owned by user) → /run (owned by root) during canonicalization of run.
Running create action for entry L /run/opengl-driver-32
Detected unsafe path transition / (owned by user) → /run (owned by root) during canonicalization of run.
```
