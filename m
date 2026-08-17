From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gloomberb: init at 0.10.4
Date: Mon, 17 Aug 2026 19:55:53 +0000
Message-ID: <553698.rc3798374791@nixpkgs.nixlore.dev>
In-Reply-To: <553698.patch.1e6b6fbefac8@nixpkgs.nixlore.dev>
References: <553698@nixpkgs.nixlore.dev> <553698.patch.1e6b6fbefac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553698#discussion_r3798374791
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gloomberb/package.nix b/pkgs/by-name/gl/gloomberb/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +}:
> +let
> +  # bun build --compile embeds the OpenTUI native package matching the
> +  # build platform; this mirrors how upstream scripts/build.ts picks it.

The comment says the embedded OpenTUI native package matches the “build platform”, but the selection uses `stdenv.hostPlatform.system` (i.e. the runtime/target platform). This is misleading, especially in cross-compilation contexts where build != host.
