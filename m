From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: Fix crash when dragging items in the layers menu
Date: Fri, 04 Dec 2026 10:53:52 +0000
Message-ID: <594368.rc4798832616@nixpkgs.nixlore.dev>
In-Reply-To: <594368.rc4773551177@nixpkgs.nixlore.dev>
References: <594368@nixpkgs.nixlore.dev> <594368.rc4773551177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594368#discussion_r4798832616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -113,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ./fix-build-poppler-26.06.0.patch
>      # https://gitlab.com/inkscape/inkscape/-/merge_requests/8034
>      ./fix-build-poppler-26.07.0.patch
> +    # Patch is modified slightly to remove the gitlab-ci change which fails to apply
> +    # https://gitlab.com/inkscape/inkscape/-/merge_requests/7996
> +    ./fix-drag-crash.patch

The upstream MR is unmerged still, though. Are you sure the commit will not be garbage collected later?

**Edit:** Looks like they might be persistent currently but might not be eventually: https://gitlab.com/gitlab-org/gitlab/-/work_items/383032
