From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 04:25:09 +0000
Message-ID: <488508.rc2780523521@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2780523521
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -726,14 +725,18 @@ stdenv.mkDerivation (finalAttrs: {
>    postConfigure = ''
>      substituteInPlace config.h \
>        --replace "POLKIT_AGENT_BINARY_PATH" "_POLKIT_AGENT_BINARY_PATH" \
> -      --replace "SYSTEMD_CGROUP_AGENTS_PATH" "_SYSTEMD_CGROUP_AGENT_PATH"
> +      --replace "SYSTEM_SHUTDOWN_PATH" "_SYSTEM_SHUTDOWN_PATH"

Considering that

 - `SYSTEMD_CGROUP_AGENTS_PATH` was a typo
 - Not even [the right typo](https://github.com/systemd/systemd/commit/ce9067697bfc8075c10d2d618e84dd22d4ef4351)
 - The `--replace` seemingly never did anything, even at the time

We don't want to repeat the mistake, and should use `--replace-fail` here. Opinions?

* * *

~~Since the change looks *sus* as heck, because it's replacing what looks like an unrelated line, that change should at least be noted in the commit message.~~

~~A good rationale could be this:~~

 - ~~https://github.com/systemd/systemd/commit/be1d96dbc38bd1a08c4d40ac9a919a737563880c~~

I'd missed bcf1b9d8e1e454684f747cd861d627d42c7dc359, that `SYSTEMD_CGROUP_AGENTS_PATH` removal should be folded back into that commit I suppose!
