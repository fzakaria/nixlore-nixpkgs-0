From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-rebuild-ng: don't reexec when target system and host system don't match
Date: Tue, 06 Oct 2026 12:40:13 +0000
Message-ID: <570837.c6016459072@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837#issuecomment-6016459072
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada Did some minor redacting with `$redacted`; full logs are below.

Ah, I see. It seems the `nix.build(...)` or `nix.build_flake(...)` failed instead. My suggestion: call those 2 inside `try...except CalledProcessError` block and bail-out if the build fails. Please add a `logger.warning` when this happens too, it will be useful for the user to know that this is happening.

Here is where you need to change:

https://github.com/NixOS/nixpkgs/blob/7d82250cdbc66297e0a6b6e90516267e90f10a7d/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py#L38-L52

Also please fix the commit/PR title (it is `nixos-rebuild-ng` and not `nix-rebuild-ng`).
