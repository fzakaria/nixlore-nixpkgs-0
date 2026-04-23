From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Windsurf-Next as a package
Date: Thu, 23 Apr 2026 15:38:01 +0000
Message-ID: <512815.rc3131987972@nixpkgs.nixlore.dev>
In-Reply-To: <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev> <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815#discussion_r3131987972
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windsurf-next/package.nix b/pkgs/by-name/wi/windsurf-next/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  executableName = "windsurf-next";
> +  longName = "Windsurf Next";
> +  shortName = "windsurf-next";
> +  libraryName = "windsurf-next";
> +  iconName = "windsurf-next";
> +
> +  sourceRoot = if stdenv.hostPlatform.isDarwin then "Windsurf - Next.app" else "Windsurf";
> +  sourceExecutableName = if stdenv.hostPlatform.isDarwin then "Windsurf - Next" else "windsurf-next";

`longName` is set to "Windsurf Next", but the upstream bundle/executable naming you reference elsewhere in this derivation is "Windsurf - Next" (e.g., `sourceRoot` / `sourceExecutableName`, and the update script log messages). This will rename the macOS app bundle directory to "Windsurf Next.app" and the desktop entry to "Windsurf Next", which is inconsistent with the actual product name and may confuse users. Consider aligning `longName` (and, if needed, `shortName`) with the upstream "Windsurf - Next" naming to keep the app/desktop naming consistent across platforms.
