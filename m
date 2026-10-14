From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.updater: refactor `Ide` & `VersionInfo` methods
Date: Wed, 14 Oct 2026 20:35:27 +0000
Message-ID: <573006.rc4275977430@nixpkgs.nixlore.dev>
In-Reply-To: <573006.rc4275687805@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev> <573006.rc4275687805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006#discussion_r4275977430
X-GitHub-Login: MattSturgeon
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

I don't mind. I have a local diff I can push up if you _want_ `__str__`.

However, `__str__` ends up as dead code in the next PR in the stack, because usage changes from rendering a nix expression to constructing a python dict:
```
system: {"url": url.url, "hash": url.sri_hash}
```
