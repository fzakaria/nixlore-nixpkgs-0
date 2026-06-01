From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Mon, 01 Jun 2026 11:12:39 +0000
Message-ID: <521460.rc3333652588@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3333601074@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3333601074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3333652588
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  };
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${finalAttrs.src}/yarn.lock";
> +    hash = "sha256-OvVhxOn3hqWuqaK62fFdbSe3MZhQe4PXllihaLqNOyc=`";
> +  };
> +
> +  electronZip = fetchurl {

`electron.meta.platforms` is also quite broad, are you sure your application actually supports them? `electron_38.meta.platforms` is quite smaller but still includes, e.g., darwin and aarch variants.

(The previous download link was also not valid here if the target system is not x86-linux)
