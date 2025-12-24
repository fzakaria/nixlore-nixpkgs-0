From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 10:09:42 +0000
Message-ID: <470774.rc2645334309@nixpkgs.nixlore.dev>
In-Reply-To: <470774.rc2641638106@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.rc2641638106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2645334309
X-GitHub-Login: theCapypara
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

I think I'll keep it like this for now, since I think it's probably still better to not rely on unstable features if we don't need to, even though realistically I don't think the nix command will really change all that much in the future anymore with how much it's already used.
