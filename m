From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Mon, 25 May 2026 23:12:01 +0000
Message-ID: <524225.rc3300274660@nixpkgs.nixlore.dev>
In-Reply-To: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3300274660
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +    StartupWMClass=Antigravity
> +    EOF
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

We are ongoing on an effort to remove `meta = with lib;`, so we want to avoid introducing new instance of this pattern. Please with `lib.licenses` and `with lib.maintainers` directly.
