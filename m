From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add script for detecting vendored Chromium versions
Date: Thu, 15 Oct 2026 00:53:45 +0000
Message-ID: <559232.rc4277862414@nixpkgs.nixlore.dev>
In-Reply-To: <559232.patch.7210b77fe255@nixpkgs.nixlore.dev>
References: <559232@nixpkgs.nixlore.dev> <559232.patch.7210b77fe255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559232#discussion_r4277862414
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-vendored-chromium.py b/maintainers/scripts/get-vendored-chromium.py
> @@ -0,0 +1,187 @@
> [...]
> +        return subprocess.check_output(args, env=nix_env).decode()
> +    except subprocess.CalledProcessError:
> +        return None
> +
> +
> +def get_electron_packages() -> List[str]:
> +    """List of packages with the detection anchor file within it"""
> +    output = run("nix-locate", "--minimal", DETECTION_FILE)

This dependency is not captured in nix shebang above. Moreover, run() swallows this fact and the script reports an (empty) success. Even if I run it with nix-index, if database is not initialized (it's not on my machine), the script doesn't report an error.

Ideally, the script would not have these ambient dependencies: it would add nix-index via nix-shebang and initialize the database in a temporary directory.
