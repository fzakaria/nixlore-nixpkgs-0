From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanilla-wiiu: init at 0-unstable-2026-09-03
Date: Wed, 16 Sep 2026 05:55:49 +0000
Message-ID: <560207.rc4022914593@nixpkgs.nixlore.dev>
In-Reply-To: <560207.rc4022793957@nixpkgs.nixlore.dev>
References: <560207@nixpkgs.nixlore.dev> <560207.rc4022793957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560207#discussion_r4022914593
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  postInstall = ''
> +    # namespace to match pname
> +    mv "$out/bin/vanilla" "$out/bin/vanilla-wiiu"
> +    mv "$out/bin/vanilla-pipe" "$out/bin/vanilla-wiiu-pipe"
> +    substituteInPlace "$out/share/applications/com.mattkc.vanilla.desktop" \
> +      --replace-fail "Exec=vanilla" "Exec=vanilla-wiiu"
> +
> +    # unsure whether these are dev artifacts or genuine required libraries. As far as I can tell, they're dev artifacts

Sure, sounds good. Though if you do need to make changes for any reason, I'm happy to re-review.
