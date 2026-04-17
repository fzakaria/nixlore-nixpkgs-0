From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 17 Apr 2026 00:33:05 +0000
Message-ID: <504779.rc3097225712@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3097225712
X-GitHub-Login: copilot-pull-request-reviewer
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

The `.env` heredoc terminator is indented. In a shell heredoc (`<<EOF`), the closing `EOF` must start at the beginning of the line (or you must use `<<-EOF` with tabs). As written, the heredoc likely won’t terminate and the build will hang/fail. Consider either unindenting the heredoc content/terminator (and preferably using a quoted delimiter like `<<'EOF'`), or avoid the heredoc entirely by setting these `REACT_APP_*` values via the `env.` attributes on the derivation.
```suggestion
      cat > .env <<'EOF'
REACT_APP_HEADLAMP_PRODUCT_NAME=Headlamp
REACT_APP_ENABLE_REACT_QUERY_DEVTOOLS=false
REACT_APP_HEADLAMP_SIDEBAR_DEFAULT_OPEN=true
EOF
      echo "REACT_APP_HEADLAMP_VERSION=${version}" >> .env
      echo "REACT_APP_HEADLAMP_GIT_VERSION=v${version}" >> .env
```
