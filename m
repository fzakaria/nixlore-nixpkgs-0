From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ssh-generator
Date: Fri, 10 Apr 2026 15:14:16 +0000
Message-ID: <506755.c4224762716@nixpkgs.nixlore.dev>
In-Reply-To: <506755@nixpkgs.nixlore.dev>
References: <506755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506755#issuecomment-4224762716
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixing the service is quite intransparent, since you have to override the wrong path in ExecStopPre and ExecStopPre (which is not very obvious).

I disagree. This is a well established pattern that we use for all other similar services.

> Isn't it cleaner and more transparent to just fix the hardcoded path in systemd? With a patched path, things work as intended out of the box.

No. Any such fixes and patches in the systemd derivation make it much harder to maintain. Additionally, these changes then have to unnecessarily go through staging.

Fixing this via the module system means (1) you get the change faster in a branch you care about, (2) we avoid mass rebuilds, (3) there is less danger for breakage, (4) systemd stays more maintainable.

Ideally, you would submit a patch upstream for systemd to make this rely on their meson variable `libexecdir` then we wouldn't require any changes on our side because we set this variable accordingly.
