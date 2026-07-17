From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Fri, 17 Jul 2026 06:45:37 +0000
Message-ID: <539002.rc3600957021@nixpkgs.nixlore.dev>
In-Reply-To: <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3600957021
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -42,24 +43,72 @@
> [...]
> +  # a CA-cert error. Ladybird's own `--certificate` option both points curl at
> +  # the given bundle and adds its directory to the Landlock allowlist (see
> +  # Services/RequestServer/SandboxLinux.cpp), so pass the Nix cacert bundle
> +  # explicitly. Referencing it through the wrapper keeps it a normal runtime
> +  # dependency (tracked by Nix) rather than a build-time-frozen path.
> +  # Remove once upstream reads the trust store before sandboxing
> +  # (https://github.com/LadybirdBrowser/ladybird/pull/10256).
> +  caBundle = "${cacert}/etc/ssl/certs/ca-bundle.crt";

We don't need _two_ AI-generated walls of text explaining why we do this. Let's remove this one and inline the definition. However, let's keep the last sentence: that one is important.
