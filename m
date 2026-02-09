From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 11:04:06 +0000
Message-ID: <488508.rc2782006971@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780523521@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780523521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2782006971
X-GitHub-Login: nikstur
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

> We don't want to repeat the mistake, and should use --replace-fail here. Opinions?

Sure, but I don't think we need to do it in this PR.

> I'd missed https://github.com/NixOS/nixpkgs/commit/bcf1b9d8e1e454684f747cd861d627d42c7dc359, that SYSTEMD_CGROUP_AGENTS_PATH removal should be folded back into that commit I suppose!

Not sure I understand what you're trying to say/want me to do.
