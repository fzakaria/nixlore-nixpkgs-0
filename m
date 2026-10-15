From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add script for detecting vendored Chromium versions
Date: Thu, 15 Oct 2026 04:18:21 +0000
Message-ID: <559232.rc4278956954@nixpkgs.nixlore.dev>
In-Reply-To: <559232.rc4277862414@nixpkgs.nixlore.dev>
References: <559232@nixpkgs.nixlore.dev> <559232.rc4277862414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559232#discussion_r4278956954
X-GitHub-Login: RossSmyth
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

init of the database takes forever, I am pulling it from the ambient environment on purpose.
