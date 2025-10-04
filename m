From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Sat, 04 Oct 2025 11:57:01 +0000
Message-ID: <446981.rc2403935796@nixpkgs.nixlore.dev>
In-Reply-To: <446981.rc2387914751@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev> <446981.rc2387914751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#discussion_r2403935796
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -52,83 +62,132 @@ let
> [...]
> +  # Maintainer note: building the dashboard requires a python environment with a
> +  # built version of python-matter-server. To support bundling the dashboard
> +  # with the python-matter-server, the build is parameterized to build without
> +  # a dependency on the dashboard, breaking a cyclical dependency. First,
> +  # python-matter-server is built without the dashboard, then the dashboard is
> +  # built, then python-matter-server is built again with the dashboard.
> +  matterServerLib = (
> +    withDashboard:

Great suggestion.
