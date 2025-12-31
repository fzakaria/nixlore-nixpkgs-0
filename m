From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 13:02:28 +0000
Message-ID: <475183.rc2655373584@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655373584
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
> @@ -0,0 +1,36 @@
> [...]
> +
> +def run_bin_update(ide: Ide, info: VersionInfo, _config: UpdaterConfig):
> +    urls_nix = ""
> +    for system, url in info.urls.items():
> +        urls_nix += f"""
> +        {system} = {{
> +          url = "{url}";
> +          sha256 = "{info.download_sha256(system)}";

As a TODO item, this could be an SRI hash
