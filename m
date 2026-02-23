From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 09:38:22 +0000
Message-ID: <493253.rc2839867127@nixpkgs.nixlore.dev>
In-Reply-To: <493253@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#discussion_r2839867127
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -346,7 +346,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        GaetanLepage
>        niklaskorz
>      ];
> -    mainProgram = "zeditor";
> +    mainProgram = executableName;

Unrelated to this PR but I guess it's fine to keep. I do want to note that `executableName` is currently only used for the FHS and does not have any effect on what the binary inside `$out/bin/` is called. If this stays, I'd adjust the installPhase to also use `executableName` for this and split it into a separate commit.
