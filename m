From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Sat, 19 Jul 2025 09:24:51 +0000
Message-ID: <426308.rc2217254308@nixpkgs.nixlore.dev>
In-Reply-To: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r2217254308
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
> @@ -0,0 +1,266 @@
> [...]
> +    repo = "azure-pipelines-agent";
> +    tag = "v${version}";
> +    hash = "sha256-7wd7fYI/cCfAz3usUzH6pyJ5mVAPpo6LNlbXOYcZ47k=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      git -C $out rev-parse --short HEAD > $out/.git-revision
> +      rm -rf $out/.git
> +    '';

Since you made another change to the source, regenerate the hash once again
