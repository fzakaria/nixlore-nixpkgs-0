From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: init at 0.28.6
Date: Fri, 27 Mar 2026 10:27:55 +0000
Message-ID: <498518.rc3000189983@nixpkgs.nixlore.dev>
In-Reply-To: <498518.rc2997884724@nixpkgs.nixlore.dev>
References: <498518@nixpkgs.nixlore.dev> <498518.rc2997884724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498518#discussion_r3000189983
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "raphael-xiv"
> +    "--package"
> +    "raphael-cli"
> +  ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.runtimeDependencies}" \
> +      "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"

This format is how it was recommended for me in [tmc-cli](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/tm/tmc-cli/package.nix) when setting up `versionCheckHook`. Sadly the user who recommended it has deleted their account so I cannot link to the conversation had back then. The expansions may not be necessary to make it work, but they also aren't liable to break so I personally don't believe it needs changing based on the argument of necessity.

EDIT: If there is some reason to replace the `{placeholder "out"}` part with just `out`, I'm interested in hearing what that is. Removing the `finalAttrs` part makes less sense to me though, given the other point of review was to reduce duplication of identical information. Why not reuse it, if it's already something that needs to be defined?
