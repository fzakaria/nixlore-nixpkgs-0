From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redis-om: 0.3.5 -> 1.1.0
Date: Mon, 08 Jun 2026 14:33:59 +0000
Message-ID: <517341.rc3374036524@nixpkgs.nixlore.dev>
In-Reply-To: <517341@nixpkgs.nixlore.dev>
References: <517341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517341#discussion_r3374036524
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redis-om/dont-use-ruff.patch b/pkgs/development/python-modules/redis-om/dont-use-ruff.patch
> @@ -0,0 +1,16 @@
> [...]
> ++++ b/make_sync.py
> +@@ -150,11 +150,6 @@ def main():
> +         with open(redisvl_file, "w") as f:
> +             f.write(content)
> + 
> +-    # Ensure generated sync code is formatter-clean for CI lint checks.
> +-    subprocess.run(
> +-        ["ruff", "format", str(redis_om_dir), str(tests_sync_dir)],

You could just stub "ruff" with "true" and we wouldn't even need to carry a patch 😆
