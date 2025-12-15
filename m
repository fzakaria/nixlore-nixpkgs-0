From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 15 Dec 2025 12:04:36 +0000
Message-ID: <470774.rc2619132453@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2619132453
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
> @@ -80,6 +81,33 @@ def prefetch_android(variant: str, buildNumber: str) -> str:
> [...]
> +    output = subprocess.run(["nurl", "--expr", f'''
> +        (import {nixpkgs_path} {{}}).callPackage {jps_repo_nix} {{
> +            jbr = (import {nixpkgs_path} {{}}).jetbrains.jdk-no-jcef;
> +            src = {root_path};
> +            jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +        }}
> +    '''], capture_output=True, check=True, text=True)
> +    return convert_hash_to_sri(output.stdout.strip())

A shame we can't handle these with nix-prefetch-url
