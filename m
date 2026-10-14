From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Wed, 14 Oct 2026 11:10:24 +0000
Message-ID: <573125.rc4270000585@nixpkgs.nixlore.dev>
In-Reply-To: <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4270000585
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/README.md b/pkgs/by-name/cl/cloudquery/README.md
> @@ -0,0 +1,295 @@
> [...]
> +
> +#### How withPlugins Works
> +
> +The `withPlugins` function:
> +1. Takes a list of plugin derivations
> +2. Creates a symlink tree combining all plugins in a single directory
> +3. Wraps the cloudquery binary with the `NIX_CQ_PLUGINS` environment variable pointing to this directory
> +4. When you run `cloudquery`, all plugins are automatically discoverable

They are not "automatically discoverable", you need to actually specify the path as described below

```suggestion
4. This variable needs to be interpolated into the plugin path in the corresponding config, so `cloudquery` can find the executable when it runs
```
