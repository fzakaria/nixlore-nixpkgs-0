From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Thu, 16 Apr 2026 11:26:45 +0000
Message-ID: <510296.rc3092825989@nixpkgs.nixlore.dev>
In-Reply-To: <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3092825989
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,45 @@
> [...]
> -      git -C $out rev-parse HEAD > $out/COMMIT
> -      rm -rf $out/.git
> -    '';
> +    hash =
> +      if stdenv.hostPlatform.isDarwin then
> +        "sha256-SfMI9qLk/L4Zh5kgqEO0QoqonBQTl5JCuickpe1Q3lU=" # For some reason there is a hash mismatch on darwin.
> +      else
> +        "sha256-38NFrKNkVp3hvv5/4bT2JR6mi5Pb7Atx/1xbx5HmOX4=";

`fetchFromGitHub` is a fixed-output fetch; the source hash should not vary by host platform. The current `if stdenv.hostPlatform.isDarwin then ... else ...` hides a hash mismatch instead of resolving it and makes evaluation/substitution inconsistent across platforms (including cross builds). Please compute a single correct `hash` for the tag and drop the platform conditional (and `stdenv` from args if it’s no longer needed).
