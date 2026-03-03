From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-shell: 4.5.0 -> 4.6.7, noctalia-qs: init at 0.0.9
Date: Tue, 03 Mar 2026 00:18:00 +0000
Message-ID: <495434.rc2875379628@nixpkgs.nixlore.dev>
In-Reply-To: <495434.rc2872255687@nixpkgs.nixlore.dev>
References: <495434@nixpkgs.nixlore.dev> <495434.rc2872255687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495434#discussion_r2875379628
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
> +    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
> +  ];
> +
> +  cmakeBuildType = "RelWithDebInfo";
> +  separateDebugInfo = true;
> +  dontStrip = false;
> +

The default behavior of @r-ryantm is to run `nixpkgs-update` which will lookup repology and such for newer releases and will also run whatever update script is set in `passthru.updateScript`.

In this instance, it will also run `nix-update` (https://github.com/Mic92/nix-update) which has additional ways to detect updates.
