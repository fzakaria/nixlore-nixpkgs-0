From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: fix static site export
Date: Tue, 13 Oct 2026 15:02:32 +0000
Message-ID: <570268.rc4260325981@nixpkgs.nixlore.dev>
In-Reply-To: <570268.patch.1b3de3422458@nixpkgs.nixlore.dev>
References: <570268@nixpkgs.nixlore.dev> <570268.patch.1b3de3422458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570268#discussion_r4260325981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -6,13 +6,31 @@
> [...]
> +  # The static site template is loaded at runtime from the classpath resource
> +  # /static.zip. Upstream gitignores src/main/resources/static.zip and generates
> +  # it with ui.sh, which copies assets out of a sibling structurizr/ui checkout,
> +  # so it is absent from the git tree and has to be rebuilt here.
> +  #
> +  # This revision is the one whose assets match the 2025.05.28 release
> +  # byte-for-byte; bump it alongside version.
> +  ui = fetchFromGitHub {

We should abort the build if it does not match.
