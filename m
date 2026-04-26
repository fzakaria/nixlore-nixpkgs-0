From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Sun, 26 Apr 2026 08:27:45 +0000
Message-ID: <491081.rc3143210348@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc3143175755@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc3143175755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3143210348
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  # Workspace dependencies break the Nix build which expects
> +  # all dependencies to be resolved via the lockfile.
> +  preBuild = ''
> +    yq -i 'del(.resolution)' pubspec.yaml
> +  '';
> +
> +  passthru = {
> +    updateScript = lib.getExe (callPackage ./update.nix { });

No need for that emoji, I wrote the reply before I saw your edit. I was replying to what you first wrote.

Using writeShellScript would introduce a bunch of mess because it would push a bunch of complexity into bash only to remove 13 characters from the package.nix. It trades long-term reliability and safety for a tiny bit of syntactic sugar. That would lead to a much worse solution IMO. Therefore I don't won't do that.
