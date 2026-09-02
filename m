From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: support dynamic modules
Date: Wed, 02 Sep 2026 17:30:37 +0000
Message-ID: <537190.rc3916863897@nixpkgs.nixlore.dev>
In-Reply-To: <537190.patch.27719f242554@nixpkgs.nixlore.dev>
References: <537190@nixpkgs.nixlore.dev> <537190.patch.27719f242554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537190#discussion_r3916863897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -278,16 +298,36 @@ stdenv.mkDerivation {
>        noSourceRefs = lib.concatMapStrings (
>          m: "remove-references-to -t ${m.src} $(readlink -fn $out/bin/nginx)\n"
>        ) modules;
> +      # Strip build-time source refs from the built .so files so they pass
> +      # disallowedReferences, then emit a snippet of absolute load_module
> +      # paths for the NixOS module to include.

Describing what happens isn't very helpful.
If there's a reason to document the "why", that's good, otherwise please don't.
