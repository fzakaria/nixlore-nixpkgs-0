From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-documentserver: add document-{templates,formats}
Date: Mon, 18 May 2026 13:50:20 +0000
Message-ID: <521578.rc3259414744@nixpkgs.nixlore.dev>
In-Reply-To: <521578.patch.e9c2b96139a4@nixpkgs.nixlore.dev>
References: <521578@nixpkgs.nixlore.dev> <521578.patch.e9c2b96139a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521578#discussion_r3259414744
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
> @@ -27,6 +27,14 @@ let
> [...]
>      hash = "sha256-uN1L/4I7wrg0BqAAu3zdn8LqtdfJDAHnAMbCvzQnOvI=";
>    };
> +  # This is required but not included in the submodules for some reason.
> +  # https://github.com/ONLYOFFICE/server/blob/34adaeeb4cc1e032a5cf188924880a25546dc67c/Makefile#L81-L83
> +  document-templates-src = fetchFromGitHub {
> +    owner = "ONLYOFFICE";
> +    repo = "document-templates";
> +    tag = "v9.3.1.1";

perhaps go straight for 9.3.1.11?

(for `server` we follow the git worktree reference from `DocumentServer`, but at first there doesn't seem to be one for document-templates)
