From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:26:35 +0000
Message-ID: <567569.rc4295711787@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288248415@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288248415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295711787
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
> +# load: build/server.js becomes a re-export of server.bundle.mjs (avoids
> +# resolving @modelcontextprotocol/sdk), only zod stays vendored for real.
> +#
> +# zod is pinned as passthru.zod (not a plain let-binding) and synced by
> +# ./update-zod.sh, so `nix-update context-mode` refreshes both the version
> +# and the hash unattended - see updateScript below.
> +# TODO: drop the zod pin and the two shims once context-mode bundles its
> +# opencode plugin entry as a function export.

Done
