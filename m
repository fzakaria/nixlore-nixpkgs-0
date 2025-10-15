From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 18:58:19 +0000
Message-ID: <452275.rc2433638592@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2433638592
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,67 +1,91 @@
> [...]
> -    mkdir -p $out/lib
> -    cp -r runtime $out/lib
> -    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> -    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> -    cp contrib/Helix.desktop $out/share/applications
> -    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
> -  '';
> +    propagatedBuildInputs = [

Why's this here? If Helix is included in a build I don't think it needs to propagate its runtime directory for the rest of the build. Nix is smart enough to see the path embedded in the executable from the `HELIX_DEFAULT_RUNTIME`, and pull it down. That's how Nix is able to get runtime deps.

https://github.com/user-attachments/assets/499a09f5-4d7e-4915-b18e-f27f13417a3d
