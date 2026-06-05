From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 08:36:12 +0000
Message-ID: <519448.rc3361456166@nixpkgs.nixlore.dev>
In-Reply-To: <519448.rc3361354424@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.rc3361354424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3361456166
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/test-script.py b/nixos/tests/cosmic/test-script.py
> @@ -0,0 +1,319 @@
> [...]
> +    """
> +    The ydotool requires a daemon to be running.
> +    """
> +    xdg_runtime_dir = os.getenv("XDG_RUNTIME_DIR") or f"/run/user/{os.getuid()}"
> +    ydotool_daemon_socket_path = f"{xdg_runtime_dir}/.ydotool_socket"
> +    ydotool_daemon_process = subprocess.Popen(
> +        [
> +            f"{cli_args.ydotool_drv_store_path}/bin/ydotoold",

I'm pretty sure that there was a reason during my testing but it may have changed after the cleanup. Let me test this out and get back.
