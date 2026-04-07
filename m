From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Tue, 07 Apr 2026 15:01:57 +0000
Message-ID: <466312.rc3045923138@nixpkgs.nixlore.dev>
In-Reply-To: <466312.patch.c05492cbe729@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev> <466312.patch.c05492cbe729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#discussion_r3045923138
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -86,11 +83,14 @@ buildGoModule rec {
> [...]
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "autobrr-web"
> +      ];
> +    };
> +    tests.testService = nixosTests.autobrr;

And this should also be in a different commit.
