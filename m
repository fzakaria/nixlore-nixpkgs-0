From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-init: fails to setup `/etc` on an empty root, resulting in a failure to `systemctl switch-root`
Date: Fri, 10 Oct 2025 19:37:36 +0000
Message-ID: <450765.c3392058014@nixpkgs.nixlore.dev>
In-Reply-To: <450765@nixpkgs.nixlore.dev>
References: <450765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450765#issuecomment-3392058014
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-init` can only be used with `system.overlay.enable = true` and `services.userborn.enable = true`. I should've added these as assertions to the nixos-init module.

This probably has nothing to do with `/` on tmpfs but you just didn't recognize it before because your `/etc` was already populated by previous generations.
