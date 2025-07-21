From: "rageblob" <rageblob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat(kde): introduce Plasma6 styling plugin `Klassy`
Date: Mon, 21 Jul 2025 22:04:11 +0000
Message-ID: <426928.rc2220453227@nixpkgs.nixlore.dev>
In-Reply-To: <426928.rc2217809979@nixpkgs.nixlore.dev>
References: <426928@nixpkgs.nixlore.dev> <426928.rc2217809979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426928#discussion_r2220453227
X-GitHub-Login: rageblob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/klassy/package.nix b/pkgs/kde/plasma/klassy/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "klassy";
> +  version = "6.4.breeze6.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulmcauley";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0hrr8kg988qzpk8mccc8kk9lah9b89wx0h47s1981wvb9bci5dpr";

I'm not sure it's possible to provide an SRI hash here?
I got inspired by [this](https://discourse.nixos.org/t/i-want-to-build-a-custom-package-klassy-for-my-nixos-installation-please-help-me-refine-the-default-nix-file/50540/4) post over on the NixOS forum and the original poster there had provided an SRI hash.
But when I ran their code nix threw an error about the hash being incorrect.
The value I used here in line 17 is what I got when calling `nix-prefetch-url --type sha256 --unpack https://github.com/paulmcauley/klassy/archive/refs/tags/6.4.breeze6.4.0.tar.gz` and this works flawlessly.
