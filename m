From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clashmi: init at 1.0.12.162
Date: Mon, 03 Nov 2025 10:31:35 +0000
Message-ID: <458012.rc2486009949@nixpkgs.nixlore.dev>
In-Reply-To: <458012.patch.a87bb5ad8dc8@nixpkgs.nixlore.dev>
References: <458012@nixpkgs.nixlore.dev> <458012.patch.a87bb5ad8dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458012#discussion_r2486009949
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "clashmi";
> +  version = "1.0.12.162";
> +
> +  src = fetchurl {
> +    url = "https://github.com/KaringX/clashmi/releases/download/v${finalAttrs.version}/clashmi_${finalAttrs.version}_linux_amd64.deb";

why not `fetchFromGitHub`? if the repo contains all necessary files (even if those are unfree blobs, as long as they're on-site), we can build from source (there's a Flutter builder in Nixpkgs)
