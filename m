From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*-oss: updater: handle error on unreleased source versions
Date: Thu, 19 Feb 2026 10:24:21 +0000
Message-ID: <485078.rc2826886226@nixpkgs.nixlore.dev>
In-Reply-To: <485078.rc2819124912@nixpkgs.nixlore.dev>
References: <485078@nixpkgs.nixlore.dev> <485078.rc2819124912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485078#discussion_r2826886226
X-GitHub-Login: theCapypara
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

Sounds good, I'll make those changes later. Changing this PR to draft until then.
