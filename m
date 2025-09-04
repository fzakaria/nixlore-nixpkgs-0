From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lifeograph: 3.0.3 -> 3.0.4
Date: Thu, 04 Sep 2025 18:53:40 +0000
Message-ID: <440076.rc2323172530@nixpkgs.nixlore.dev>
In-Reply-To: <440076.patch.493997c868b3@nixpkgs.nixlore.dev>
References: <440076@nixpkgs.nixlore.dev> <440076.patch.493997c868b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440076#discussion_r2323172530
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
> @@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
>      libshumate

1 line up (not allowed to comment there by github), `libchamplain`.

Should be replaced with `(libchamplain.override { withLibsoup3 = true; })`, because otherwise it doesn't evaluate, because libsoup2 is marked as insecure. It seems to build like that on `x86_64-linux`.
