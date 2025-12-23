From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Tue, 23 Dec 2025 01:07:39 +0000
Message-ID: <470774.rc2641638106@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641638106
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
> @@ -1,12 +1,20 @@
> [...]
>  from sys import stdout
> +from packaging import version
> +
> +UPDATES_URL = "https://www.jetbrains.com/updates/updates.xml"
> +IDES_FILE_PATH = pathlib.Path(__file__).parent.joinpath("..").joinpath("ides.json").resolve()
> +
>  
>  def convert_hash_to_sri(base32: str) -> str:

Future refactoring idea: instead of getting the hash with `nix-prefetch-url` and then later converting it to SRI with `nix-hash` or `nix hash`, you could do this in one step with `nix store prefetch-file --json`, which outputs JSON containing the `storePath` and SRI `hash`.
