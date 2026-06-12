From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 12 Jun 2026 03:19:31 +0000
Message-ID: <513735.rc3400433273@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.6348e94298c2@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.6348e94298c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3400433273
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch b/pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch
> @@ -0,0 +1,27 @@
> [...]
> +
> +
> + def init_process_group(init_method: str, rank: int, world_size: int):
> +-    torch._C._set_print_stack_traces_on_fatal_signal(True)
> ++    if (
> ++        sys.platform != "win32"
> ++        and sys.platform != "darwin"
> ++        and hasattr(torch._C, "_set_print_stack_traces_on_fatal_signal")

_set_print_stack_traces_on_fatal_signal is private so check
