From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:24:07 +0000
Message-ID: <581925.rc4528171037@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528171037
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +        # GitHub prerelease, which nix-update already skips; anchoring the
> +        # pattern to three components additionally pins the tag shape, so a tag
> +        # in some other format cannot be picked up.
> +        extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
> +      })
> +
> +      (
> +        (_experimental-update-script-combinators.copyAttrOutputToFile "trios.pubspecSource" ./pubspec.lock.json)

Does the lock need to be committed since we are using the upstream values here (and modifying them afterwards)?
