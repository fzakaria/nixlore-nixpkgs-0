From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Mon, 23 Nov 2026 10:19:01 +0000
Message-ID: <583190.rc4664403612@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4643731431@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4643731431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4664403612
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +          cp -rs ${joined}/* $out/
> +          # Remove the symlinked/read-only nix-support brought over by cp -rs
> +          chmod -R +w $out/nix-support || true
> +          rm -rf $out/nix-support
> +          # Create a fresh, fully writable directory for Nix's fixup hook
> +          mkdir -p $out/nix-support
> +        '';
> +      };

I don't think we should burden software authors with nix details.
I mentionned this point because I believe this make sense in general, even if we don't consider nix.
And also this is a common way of doing this.
