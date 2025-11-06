From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.metarocq: 9.0 -> 9.1
Date: Thu, 06 Nov 2025 09:37:13 +0000
Message-ID: <459058.rc2498225127@nixpkgs.nixlore.dev>
In-Reply-To: <459058@nixpkgs.nixlore.dev>
References: <459058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459058#discussion_r2498225127
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -79,6 +79,10 @@ let
>            cond = pr == null && (match "^github.*" domain) != null && artifact != null;
>            out = "https://github.com/${owner}/${repo}/releases/download/${rev}/${artifact}";
>          }
> +        {
> +          cond = pr == null && (match "^github.*" domain) != null && ext == "zip";
> +          out = "https://${domain}/${owner}/${repo}/archive/refs/tags/${rev}.${ext}";
> +        }

For some reason the file given by https://github.com/MetaRocq/metarocq/archive/v1.4-9.1.zip is corrupted while the one at https://github.com/MetaRocq/metarocq/archive/refs/tags/v1.4-9.1.zip isn't. Not sure the above is the best hack ever but this seems to work.
