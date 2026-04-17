From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 17 Apr 2026 00:35:06 +0000
Message-ID: <504779.rc3097237263@nixpkgs.nixlore.dev>
In-Reply-To: <504779.rc3097225712@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.rc3097225712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3097237263
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +    preBuild = ''
> +      cat > .env <<EOF
> +      REACT_APP_HEADLAMP_VERSION=${version}
> +      REACT_APP_HEADLAMP_GIT_VERSION=v${version}
> +      REACT_APP_HEADLAMP_PRODUCT_NAME=Headlamp
> +      REACT_APP_ENABLE_REACT_QUERY_DEVTOOLS=false
> +      REACT_APP_HEADLAMP_SIDEBAR_DEFAULT_OPEN=true
> +      EOF

Nix's multi-line strings strip leading whitespace before bash sees it. The build succeeds just fine.
