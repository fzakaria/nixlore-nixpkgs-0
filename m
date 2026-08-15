From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stable-diffusion-cpp: master-797-5ef4a75 -> master-820-de298c2
Date: Sat, 15 Aug 2026 12:54:35 +0000
Message-ID: <552664.rc3789398158@nixpkgs.nixlore.dev>
In-Reply-To: <552664.rc3787243027@nixpkgs.nixlore.dev>
References: <552664@nixpkgs.nixlore.dev> <552664.rc3787243027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552664#discussion_r3789398158
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
> @@ -51,8 +51,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "leejet";
>      repo = "stable-diffusion.cpp";
> -    rev = "master-797-5ef4a75";
> -    hash = "sha256-Bfft6ZqEK1+U6SoEZNKorPDNVDQNPQnt7kb+hQj6qbQ=";
> +    tag = finalAttrs.version;

rev can pick up commits, branches, or tags.
Previously the safest way to force matching a tag when there was a branch of the same name was to do `refs/tags/<name>`
Now fetchFromGitHub has the `tag` attribute which will do that safer option for you.
