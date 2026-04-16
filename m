From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Thu, 16 Apr 2026 19:21:28 +0000
Message-ID: <510385.rc3095783321@nixpkgs.nixlore.dev>
In-Reply-To: <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev> <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#discussion_r3095783321
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -57,6 +57,12 @@ def writeable_dir(arg: str) -> Path:
>  
>  def main() -> None:
>      arg_parser = argparse.ArgumentParser(prog="nixos-test-driver")
> +    arg_parser.add_argument(
> +        "-c",
> +        "--config",
> +        help="the test driver configuration file",
> +        type=Path,

Maybe add `required=True`.
