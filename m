From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 07:30:16 +0000
Message-ID: <447265.rc2390152862@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2390147238@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2390147238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390152862
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,102 @@
> [...]
> +    aarch64-darwin = "darwin-arm64";
> +  };
> +  platform = platforms.${system};
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "claude-code";
> -  version = "1.0.128";
> +  version = manifestContents.version or "unstable";

Added this to make "seeding" easier: If `manifest.json` is empty (i.e., `{}`), it fails to evaluate the derivation otherwise.
