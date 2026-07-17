From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Fri, 17 Jul 2026 05:47:32 +0000
Message-ID: <541612.rc3600648220@nixpkgs.nixlore.dev>
In-Reply-To: <541612.rc3593861707@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.rc3593861707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r3600648220
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr-eros/package.nix b/pkgs/by-name/wh/whisparr-eros/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +let
> +  inherit (lib.cli) toCommandLineGNU;
> +  inherit (lib.lists) init last optional;
> +  inherit (lib.meta) getExe';
> +  inherit (lib.strings) join optionalString;
> +  inherit (lib.versions) splitVersion;
> +  ffprobe = getExe' servarr-ffmpeg "ffprobe";
> +in

This is a fairly common pattern, and I like it for keeping the lib dependencies in one place and out of the individual call sites. That said, it's not something I'm wedded to, so I've made the change.
