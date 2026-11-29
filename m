From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Sun, 29 Nov 2026 09:33:46 +0000
Message-ID: <568903.rc4730840418@nixpkgs.nixlore.dev>
In-Reply-To: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4730840418
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nugetDeps = ./deps.json;
> +
> +  executables = [ "SubtitleEdit" ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  runtimeDeps = [
> +    ffmpeg

You should add ffmpeg to PATH in `makeWrapperArgs`: https://github.com/SubtitleEdit/subtitleedit/blob/ce66de9985b3c49b0987c86f993a2bafd282c5f2/src/ui/Logic/Media/FfmpegHelper.cs#L63-L72
