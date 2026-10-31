From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer-tools: nixos-version forces GTK icon cache rebuild on unrelated commits
Date: Sat, 31 Oct 2026 00:04:39 +0000
Message-ID: <581144.c6536195676@nixpkgs.nixlore.dev>
In-Reply-To: <581144@nixpkgs.nixlore.dev>
References: <581144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581144#issuecomment-6536195676
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me see if I understand this correctly: since `nixos-version` is in `environment.systemPackages` and changes for any change in the configuration, it ends up rebuilding the GTK cache because it?

yes. `system.configurationRevision` changes -> `nixos-version` changes -> `environment.systemPackages` changes -> GTK cache derivation inputs changes -> GTK cache rebuild

> However we could expose this information in some other way, say a JSON file that is exposed in ` /run/current-system`; this file could be consumed by `nixos-version` and `nixos-rebuild`.

Yes. This was also already proposed in https://github.com/NixOS/nixpkgs/issues/209835 through not chosen for some unexplained reason. IMO it should be enough to expose all info from `nixos-version --json` in a static `run/current-system/nixos-version.json` and make `nixos-version` read it & parse it for the other flags. But then it would be more efficient to make `nixos-rebuild` read the same JSON data directly.

I could help implementing this if it would be accepted
