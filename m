From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*-oss: updater: handle error on unreleased source versions
Date: Tue, 17 Feb 2026 21:16:24 +0000
Message-ID: <485078.rc2819124912@nixpkgs.nixlore.dev>
In-Reply-To: <485078.patch.0ab0682ff9e9@nixpkgs.nixlore.dev>
References: <485078@nixpkgs.nixlore.dev> <485078.patch.0ab0682ff9e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485078#discussion_r2819124912
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py
> @@ -151,8 +152,17 @@ def maven_out_path(jb_root: Path, name: str) -> Path:
> [...]
> +    except CalledProcessError:
> +        print(
> +            f"[!] Unable to fetch sources for version {info.version}. "
> +            f"This probably means, that JetBrains has not published a source release yet for this version. "
> +            f"Check: https://github.com/JetBrains/intellij-community/releases and https://github.com/JetBrains/android/tags"
> +        )
> +        print(f"[!] Skipping update of {ide.name}.")
> +        return

This should probably print to stderr. I also wonder if the final exit code should be non-zero if we had to skip an update due to an unexpected error?
