From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Wed, 28 Oct 2026 08:57:58 +0000
Message-ID: <579655.rc4398627464@nixpkgs.nixlore.dev>
In-Reply-To: <579655.rc4393593922@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev> <579655.rc4393593922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4398627464
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  ];
> +
> +  buildAndTestSubdir = "src-tauri";
> +
> +  tauriBuildFlags = [
> +    "--no-bundle"
> +    "--features"
> +    "custom-protocol"

I disabled this because otherwise without `--no-bundle` we got some signing trouble. However, I noticed tine itself checks for updates and offers to update. I filed this with the project to add an option to disable this feature. But packaging works, its just confusing for users.
