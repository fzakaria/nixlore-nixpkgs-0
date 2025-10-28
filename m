From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-aliases: cleanups and keep-sorted
Date: Tue, 28 Oct 2025 12:43:25 +0000
Message-ID: <455798.rc2469440901@nixpkgs.nixlore.dev>
In-Reply-To: <455798.patch.3b6b9ffc2d40@nixpkgs.nixlore.dev>
References: <455798@nixpkgs.nixlore.dev> <455798.patch.3b6b9ffc2d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455798#discussion_r2469440901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -96,17 +96,17 @@ stubs
> [...]
> +  discrete-scroll = throw "'discrete-scroll' has been renamed to/replaced by 'discrete-scroll'"; # Converted to throw 2025-10-28
>    ditto = throw "'darwin.ditto' has been removed, because it was impure and unused"; # Added 2025-10-18
>    libresolvHeaders = throw "darwin.libresolvHeaders has been removed; use `lib.getInclude darwin.libresolv`"; # Converted to throw 2025-07-29
>    libutilHeaders = throw "darwin.libutilHeaders has been removed; use `lib.getInclude darwin.libutil`"; # Converted to throw 2025-07-29
> -  moltenvk = pkgs.moltenvk; # Added 2024-10-06
> -  opencflite = pkgs.opencflite; # Added 2024-05-02
> +  moltenvk = throw "'moltenvk' has been renamed to/replaced by 'moltenvk'"; # Converted to throw 2025-10-28
> +  opencflite = throw "'opencflite' has been renamed to/replaced by 'opencflite'"; # Converted to throw 2025-10-28

This causes infinite recursion while reviewing.

My best guess is that some of these are not meant to be treated that way.
