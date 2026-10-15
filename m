From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Thu, 15 Oct 2026 23:02:18 +0000
Message-ID: <573125.rc4289143255@nixpkgs.nixlore.dev>
In-Reply-To: <573125.rc4282474592@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.rc4282474592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4289143255
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/README.md b/pkgs/by-name/cl/cloudquery/README.md
> @@ -0,0 +1,299 @@
> [...]
> +3. Wraps the cloudquery binary with the `NIX_CQ_PLUGINS` environment variable pointing to this directory
> +4. This variable needs to be interpolated into the plugin path in the corresponding config, so `cloudquery` can find the executable when it runs
> +
> +This is useful when you want a pre-configured CloudQuery environment with specific plugins without having to manage multiple packages.
> +
> +## Writing CloudQuery Configurations
> +
> +When using `cloudquery.withPlugins`, your configuration files must reference bundled plugins using the `${NIX_CQ_PLUGINS}` environment variable that's automatically set by the wrapper.

Thanks, the sentence now reads:

> When using `cloudquery.withPlugins`, your configuration files must reference bundled plugins using `registry: local` as well as a path that starts with the `${NIX_CQ_PLUGINS}` environment variable.
> This variable is automatically set by the wrapper to point to the directory containing the bundled plugins.
