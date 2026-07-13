From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: replace os.system with subprocess.run
Date: Mon, 13 Jul 2026 09:06:21 +0000
Message-ID: <541270.rc3569352214@nixpkgs.nixlore.dev>
In-Reply-To: <541270.patch.4abe0c81a77a@nixpkgs.nixlore.dev>
References: <541270@nixpkgs.nixlore.dev> <541270.patch.4abe0c81a77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541270#discussion_r3569352214
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/update.py b/pkgs/by-name/mi/microsoft-edge/update.py
> @@ -39,8 +39,8 @@ def write_expression():
>      version = Version.re_valid_version.match(latest["stable"]["Version"]).group(
>          "upstream_version"
>      )
> -    os.system(f'update-source-version microsoft-edge "{version}"')
> -    os.system(f'update-source-version msedgedriver "{version}"')
> +    subprocess.run(["update-source-version", "microsoft-edge", version])
> +    subprocess.run(["update-source-version", "msedgedriver", version])

Tested this update script.
