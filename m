From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 21:19:51 +0000
Message-ID: <510072.rc4160597841@nixpkgs.nixlore.dev>
In-Reply-To: <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4160597841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  # `buildstream-plugins-community` is loaded by `bst` at runtime (via
> +  # pluginbase, as configured through a project's `project.conf`), so it
> +  # always has `buildstream` in its environment when imported; drop it from
> +  # the wheel's declared dependencies instead of propagating it as a
> +  # `dependencies` entry, to avoid pulling a second `buildstream` closure
> +  # into consumers that already bundle it. Its test suite, which does need
> +  # `buildstream` present, and needs real `/dev/fuse` access that the Nix
> +  # build sandbox doesn't provide, is run as a NixOS VM test instead; see

Please shorten that comment
