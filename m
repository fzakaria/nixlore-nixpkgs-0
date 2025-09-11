From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcsnc: init at 0.1.0
Date: Thu, 11 Sep 2025 02:21:24 +0000
Message-ID: <441933.rc2338339945@nixpkgs.nixlore.dev>
In-Reply-To: <441933.rc2338302409@nixpkgs.nixlore.dev>
References: <441933@nixpkgs.nixlore.dev> <441933.rc2338302409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441933#discussion_r2338339945
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcsnc/package.nix b/pkgs/by-name/lr/lrcsnc/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-ww+SXy29woGlb120sj1oGb4MIQJzpBCKGpUKYsYxTMk=";
> +
> +  ldflags = [ "-X lrcsnc/internal/setup.version=${finalAttrs.version}" ];
> +
> +  # The tests try to write to a cache or directory that is read-only
> +  doCheck = false;

Thanks for the suggestion. I tried setting $HOME to a temporary directory, but the tests still require network access in addition to writable directories, which cannot run properly in the Nix sandbox.
