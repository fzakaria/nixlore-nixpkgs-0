From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.109.5 -> 1.111
Date: Mon, 09 Mar 2026 16:06:45 +0000
Message-ID: <498274.rc2906423228@nixpkgs.nixlore.dev>
In-Reply-To: <498274.rc2906351264@nixpkgs.nixlore.dev>
References: <498274@nixpkgs.nixlore.dev> <498274.rc2906351264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498274#discussion_r2906423228
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -36,20 +35,25 @@ let
> [...]
>    # This is important for the extension ecosystem.
> -  version = "1.109.5";
> +  version = "1.111.0";
> +
> +  # The update server (update.code.visualstudio.com) expects the version path
> +  # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
> +  # Upstream GitHub release tags may use X.Y, which is why this normalization is needed.
> +  downloadVersion = lib.versions.pad 3 version;

Hold your horses, I wanted to make sure the changes looked reasonable before adding myself to the list
