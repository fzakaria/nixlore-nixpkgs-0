From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Tue, 15 Sep 2026 18:32:49 +0000
Message-ID: <553394.rc4018943559@nixpkgs.nixlore.dev>
In-Reply-To: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4018943559
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -31,13 +34,15 @@
> [...]
> -  src = fetchgit {
> -    url = "https://git.libcamera.org/libcamera/libcamera.git";
> -    rev = "v${version}";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "camera";
> +    repo = "libcamera";
> +    tag = "v${finalAttrs.version}";

According to https://libcamera.org/contributing.html#source-code, this is actually not the primary repository. I am happy to use the freedeskop mirror if that is what it takes to make `nix-update-script` work though.
