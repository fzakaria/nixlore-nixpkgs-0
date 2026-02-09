From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 13:23:34 +0000
Message-ID: <488508.rc2782615334@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2780523521@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2780523521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2782615334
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

> Sure, but I don't think we need to do it in this PR.

For the newly introduced `--replace`, why not? I haven't checked and don't really care about any other `--replace`.


* * *

> Not sure I understand what you're trying to say/want me to do.

The

```diff
-      --replace "SYSTEMD_CGROUP_AGENTS_PATH" "_SYSTEMD_CGROUP_AGENT_PATH"
```

change is in the wrong commit.

(I guess github made this confusing; I added the comment within the commit view, not on the PR diff view...)
