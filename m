From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Mon, 16 Mar 2026 18:10:08 +0000
Message-ID: <494835.rc2942081806@nixpkgs.nixlore.dev>
In-Reply-To: <494835.patch.585391348eb2@nixpkgs.nixlore.dev>
References: <494835@nixpkgs.nixlore.dev> <494835.patch.585391348eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494835#discussion_r2942081806
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -37,8 +39,10 @@ stdenv.mkDerivation rec {
>    dontWrapQtApps = true;
>  
>    cmakeFlags = [
> -    "--preset linux-x86_64"
> +    "--preset ubuntu-x86_64"

`cmakeFlags` passes the preset as a single argument containing a space ("--preset ubuntu-x86_64"). This is fragile if `cmakeFlags` is ever treated as a bash array (e.g., when `__structuredAttrs` is enabled), because CMake expects `--preset` and the preset name as separate argv entries; consider changing this to two list items to match how `obs-studio` passes presets.
