From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.updater: refactor `Ide` & `VersionInfo` methods
Date: Wed, 14 Oct 2026 20:07:23 +0000
Message-ID: <573006.rc4275687805@nixpkgs.nixlore.dev>
In-Reply-To: <573006.patch.29f561543124@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev> <573006.patch.29f561543124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006#discussion_r4275687805
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_bin.py
> @@ -3,20 +3,16 @@
> [...]
>  def run_bin_update(ide: Ide, info: VersionInfo, config: UpdaterConfig) -> bool:
>      urls_nix = ""
>      for system, url in info.urls.items():
>          urls_nix += f"""
>          {system} = {{
> -          url = "{url}";
> -          hash = "{convert_hash_to_sri(info.download_sha256(system))}";
> +          url = "{url.url}";

nit, but it might read better if `HashedUrl` implemented `__str__` and just returned `url.url`.
