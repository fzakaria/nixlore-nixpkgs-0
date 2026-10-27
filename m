From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-navi: init at 0.2.3
Date: Tue, 27 Oct 2026 08:40:21 +0000
Message-ID: <575272.rc4386559926@nixpkgs.nixlore.dev>
In-Reply-To: <575272.rc4377950809@nixpkgs.nixlore.dev>
References: <575272@nixpkgs.nixlore.dev> <575272.rc4377950809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575272#discussion_r4386559926
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-navi/package.nix b/pkgs/by-name/jj/jj-navi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Workspace navigation and management for Jujutsu";
> +    homepage = "https://github.com/eersnington/jj-navi";
> +    changelog = "https://github.com/eersnington/jj-navi/blob/v${finalAttrs.version}/CHANGELOG.md";

@cohei, I retract this suggestion. It works with the current tagged source, but it can break metadata evaluation if an override replaces src with a source that has no tag. See #367739.

Please keep the existing version-based changelog URL. Sorry.
