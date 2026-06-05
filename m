From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 08:15:55 +0000
Message-ID: <519448.rc3361356221@nixpkgs.nixlore.dev>
In-Reply-To: <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.patch.5b01aec3e870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3361356221
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/test-script.py b/nixos/tests/cosmic/test-script.py
> @@ -0,0 +1,319 @@
> [...]
> +    logging.info("=" * 80)
> +    logging.info("Waiting for COSMIC DE to complete initialization")
> +
> +    notification_watcher_wait_deadline = time.monotonic() + 360
> +    notification_watcher_exists = False
> +    while time.monotonic() < notification_watcher_wait_deadline:
> +        busctl_process = subprocess.run(
> +            ["busctl", "--user", "status", "com.system76.CosmicStatusNotifierWatcher"],

Why are we relying on the PATH here and not elsewhere?
