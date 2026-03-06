From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshcentral: rewrite with buildNpmPackage
Date: Fri, 06 Mar 2026 18:33:00 +0000
Message-ID: <493026.rc2897243939@nixpkgs.nixlore.dev>
In-Reply-To: <493026.patch.2c553d42eb19@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev> <493026.patch.2c553d42eb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026#discussion_r2897243939
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshcentral/update.sh b/pkgs/by-name/me/meshcentral/update.sh
> @@ -1,54 +0,0 @@
> [...]
> -
> -# Very crude way of discovering optional dependencies. These are
> -# fetched at runtime by stock upstream, but we don't allow that kind
> -# of thing in nix :)
> -awk <meshcentral.js "
> -  BEGIN { RS=\"[\n;]\" }
> -  match(\$0, /(modules|passport) = (\[.*\])$/, a) { print a[2] }
> -  match(\$0, /(modules|passport).push\(('[^)]+')\)/, a) { print \"[\" a[2] \"]\" }

Oh yeah, we have to add this by hand to package.json, otherwise it tries to install it at runtime 🫠
