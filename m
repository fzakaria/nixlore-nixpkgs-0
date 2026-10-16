From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add script for detecting vendored Chromium versions
Date: Fri, 16 Oct 2026 00:09:06 +0000
Message-ID: <559232.rc4289536208@nixpkgs.nixlore.dev>
In-Reply-To: <559232.rc4277862414@nixpkgs.nixlore.dev>
References: <559232@nixpkgs.nixlore.dev> <559232.rc4277862414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559232#discussion_r4289536208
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

Fair. But you could document this fact in a comment and fail fast.
