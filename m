From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 15:47:47 +0000
Message-ID: <506626.c6368846485@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-6368846485
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

- Removed `configFiles` as mentioned above. Files in `/etc/intel_lpmd` can be replaced or disabled through `environment.etc`.
- Added the `org.freedesktop.intel_lpmd.service` alias to the unit. Upstream's D-Bus activation file points to `SystemdService=org.freedesktop.intel_lpmd.service`, which only exists as `Alias=` in the unit's `[Install]` section ([source](https://github.com/intel/intel-lpmd/blob/9bf8b8de3ed11c301817814fef79b3161e6294b6/data/org.freedesktop.intel_lpmd.service.in#L5), [unit](https://github.com/intel/intel-lpmd/blob/9bf8b8de3ed11c301817814fef79b3161e6294b6/data/intel_lpmd.service.in#L17-L19)). NixOS doesn't process `[Install]`, so D-Bus activation couldn't find the unit.

Drafted with Claude Code (Claude Opus 5.5).
