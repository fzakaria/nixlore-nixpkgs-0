From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_rebuild-ng:_can=E2=80=99t_rebuild_with_--target-host_on_Mac?= =?utf-8?q?OS?=
Date: Wed, 03 Sep 2025 20:46:14 +0000
Message-ID: <439945.c3250738330@nixpkgs.nixlore.dev>
In-Reply-To: <439945@nixpkgs.nixlore.dev>
References: <439945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439945#issuecomment-3250738330
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That fixed the issue, indeed. Don’t sure to understand what was wrong but thanks.

I don't remember exactly the details either, but both versions of `nixos-rebuild` have this feature that we call re-exec: it will evaluate and switch to a newer version of `nixos-rebuild` if this is available. The reason for this is because we can always ensure that you're going to switch to a new version of the program, hopefully without bugs.

However, when you're building a target configuration for a different architecture than the build host, it means that the version we evaluate and build from `nixos-rebuild` is also not native for your aystem and may not even run. The legacy version of `nixos-rebuild` always switch, even if the binary doesn't run at all. `nixos-rebuild-ng` is more smart, and will ignore the re-exec version if it fails.

So the issue here is not in `nixos-rebuild-ng`, even if this is where you're seeing the failures. The issue is because you explicitly called the legacy version of `nixos-rebuild`, it tried to re-exec, your config is using `nixos-rebuild-ng`, but since this build it is for another architecture it fails to switch.
