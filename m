From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Tue, 24 Nov 2026 13:50:12 +0000
Message-ID: <584346.rc4680938160@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4680938160
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,591 @@
> [...]
> +        installPhase = ''
> +          runHook preInstall
> +          make install-hyphDATA
> +          runHook postInstall
> +        '';
> +      }
> +      // {
> +        meta = hyphen.meta // {

Sorry, but I just noticed there's a few problems with just inherting meta:
- meta.mainProgram also gets inherited
- meta.position points to hyphen's package.nix

We should probably revert this to the state already on master.
