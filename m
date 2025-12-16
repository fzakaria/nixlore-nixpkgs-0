From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita6: init at 6.0.0-prealpha-5a2359089a
Date: Tue, 16 Dec 2025 12:13:08 +0000
Message-ID: <471326.rc2623028056@nixpkgs.nixlore.dev>
In-Reply-To: <471326.patch.f2223e7b5546@nixpkgs.nixlore.dev>
References: <471326@nixpkgs.nixlore.dev> <471326.patch.f2223e7b5546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471326#discussion_r2623028056
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krita6/package.nix b/pkgs/by-name/kr/krita6/package.nix
> @@ -0,0 +1,18 @@
> +{
> +  fetchFromGitLab,
> +  krita-unwrapped,
> +}:
> +# TODO: krita-plugin-gmic only builds with Qt5, so we simply use unwrapped version here
> +(krita-unwrapped.override { isQt6 = true; }).overrideAttrs (
> +  finalAttrs: _: {
> +    version = "6.0.0-prealpha-5a2359089a";

This is the convention used by upstream's unstable releases, we can use date in nixpkgs instead if that's preferred
