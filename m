From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.11.0 -> 0.12.0
Date: Wed, 08 Apr 2026 13:44:35 +0000
Message-ID: <506056.rc3051747609@nixpkgs.nixlore.dev>
In-Reply-To: <506056.patch.589d5fba2c9c@nixpkgs.nixlore.dev>
References: <506056@nixpkgs.nixlore.dev> <506056.patch.589d5fba2c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506056#discussion_r3051747609
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
> @@ -7,25 +7,28 @@
> [...]
> -  vendorHash = "sha256-WGRlv3UsK3SVBQySD7uZ8+FiRl03p0rzjBm9Se1iITs=";
> +  vendorHash = "sha256-8RKzJq4nlg7ljPw+9mtiv0is6MeVtkMEiM2UUdKPP3U=";
>  
>    subPackages = [ "cmd/gog" ];
>  
> +  # Committer date of tag v${version} (fixed per release for reproducible builds; update when bumping).
> +  gitCommitDate = "2026-03-09T05:52:34Z";
> +

Normally we don't hard-code very specific values here. So, we either replace them with a placeholder like `1970-01-01T00:00:00Z` or use `leaveDotGit` with some `postFetch` (which is IMO messy).
