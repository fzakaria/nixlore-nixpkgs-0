From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 15 Dec 2025 12:05:54 +0000
Message-ID: <470774.rc2619136232@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2619136232
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
> @@ -80,6 +81,33 @@ def prefetch_android(variant: str, buildNumber: str) -> str:
> [...]
> +        (import {nixpkgs_path} {{}}).rustPlatform.buildRustPackage {{
> +            name = "restarter";
> +            src = {root_path};
> +            sourceRoot = "{root_name}/native/restarter";
> +            cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +        }}
> +    '''], capture_output=True, check=True, text=True)
> +    return convert_hash_to_sri(output.stdout.strip())

I don't think we need to convert to SRI here, won't the reported hash already be in SRI format?
