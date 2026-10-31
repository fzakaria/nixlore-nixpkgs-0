From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer-tools: nixos-version forces GTK icon cache rebuild on unrelated commits
Date: Sat, 31 Oct 2026 10:44:40 +0000
Message-ID: <581144.c6542380453@nixpkgs.nixlore.dev>
In-Reply-To: <581144@nixpkgs.nixlore.dev>
References: <581144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581144#issuecomment-6542380453
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course when `nixos-rebuild` is adapted to read the JSON by itself, then this works. As long as the nixos-rebuild and the interesting system derivation (with either `nixos-version.json` and/or `nixos-version` command) being in sync. A naive implementation would rather introduce a break in `nixos-rebuild` being able to work with a mismatching `nixos-version` build & vice versa. Do you have any idea to work around that?

I would either make `nixos-rebuild` only read the new file or if you want to keep backwards compatibility try to read the file and if it is not available use `nixos-version` as a fallback.

I don't think backwards compatibility is a huge issue though since the only thing that `nixos-rebuild` uses the information from `nixos-version` is the `list-generations` action, that it is not hugely critical.
