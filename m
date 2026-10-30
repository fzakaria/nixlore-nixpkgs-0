From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer-tools: nixos-version forces GTK icon cache rebuild on unrelated commits
Date: Fri, 30 Oct 2026 21:46:01 +0000
Message-ID: <581144.c6534153132@nixpkgs.nixlore.dev>
In-Reply-To: <581144@nixpkgs.nixlore.dev>
References: <581144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581144#issuecomment-6534153132
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me see if I understand this correctly: since `nixos-version` is in `environment.systemPackages` and changes for any change in the configuration, it ends up rebuilding the GTK cache because it?

I am not the maintainer of `nixos-version`, just for `nixos-rebuild`, and sadly `nixos-rebuild` depends on the current implementation of `nixos-version`. However we could expose this information in some other way, say a JSON file that is exposed in ` /run/current-system`; this file could be consumed by `nixos-version` and `nixos-rebuild`.

Just an idea though.
