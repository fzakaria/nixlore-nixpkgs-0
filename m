From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-pomodoro: init at 0.1.0
Date: Sat, 28 Feb 2026 21:12:58 +0000
Message-ID: <495307.rc2867894913@nixpkgs.nixlore.dev>
In-Reply-To: <495307.patch.f74d9285d139@nixpkgs.nixlore.dev>
References: <495307@nixpkgs.nixlore.dev> <495307.patch.f74d9285d139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495307#discussion_r2867894913
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-pomodoro/package.nix b/pkgs/by-name/co/cosmic-ext-applet-pomodoro/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cosmic-ext-applet-pomodoro";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bgub";
> +    repo = "cosmic-ext-applet-pomodoro";
> +    tag = finalAttrs.version;

`fetchFromGitHub` is typically keyed by `rev` (commit SHA or tag name) rather than a `tag` attribute. To align with common nixpkgs conventions and avoid potential incompatibilities with fetcher implementations, prefer setting `rev = finalAttrs.version;` (or `rev = \"refs/tags/${finalAttrs.version}\"` if that’s the tag ref you intend) instead of `tag = ...`.
```suggestion
    rev = finalAttrs.version;
```
