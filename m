From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:08:41 +0000
Message-ID: <531249.rc3407524666@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407524666
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -105,20 +124,34 @@ let
> [...]
> +        "x86_64-darwin" = {
> +          url = "https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}.dmg";
> +          hash = "sha256-2gZhqCoQPCLshvZnsVgPuMTM6qwB5cTIFPi7N5+maEo=";
> +        };
> +        "aarch64-darwin" = {
> +          url = "https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}.dmg";
> +          hash = "sha256-2gZhqCoQPCLshvZnsVgPuMTM6qwB5cTIFPi7N5+maEo=";
> +        };

The Darwin sources are duplicated with identical `url`/`hash` across architectures. Consider factoring into a single `let darwinSrc = { ... };` and reusing it for both `"x86_64-darwin"` and `"aarch64-darwin"` to reduce update overhead and avoid accidental drift.
