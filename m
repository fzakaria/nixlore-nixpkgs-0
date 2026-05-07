From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:30 +0000
Message-ID: <517564.rc3199449260@nixpkgs.nixlore.dev>
In-Reply-To: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev> <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#discussion_r3199449260
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  pipewire,
> +  sjmcl-unwrapped,
> +  stdenv,
> +  symlinkJoin,
> +  udev,
> +  vulkan-loader,
> +  wrapGAppsHook3,
> +  xdg-utils,

`xdg-utils` is listed as an input but is not used. If SJMCL shells out to `xdg-open`/`xdg-mime`, it should be added to `runtimePrograms`; otherwise please remove the unused argument.
