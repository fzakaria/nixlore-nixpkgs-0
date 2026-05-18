From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: switch to binaries from npm
Date: Mon, 18 May 2026 09:16:19 +0000
Message-ID: <521496.rc3257702993@nixpkgs.nixlore.dev>
In-Reply-To: <521496.patch.1d1f55b868ef@nixpkgs.nixlore.dev>
References: <521496@nixpkgs.nixlore.dev> <521496.patch.1d1f55b868ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521496#discussion_r3257702993
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -1,90 +1,101 @@
> [...]
> +          .${_system};
> +      }
> +    ) platforms;
> +    updateScript = ./update.sh;
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "HOME=$(mktemp -d) amp --version";
> +    };

since build time of this application is likely not that bad you could try use `versionCheckHook` https://github.com/NixOS/nixpkgs/blob/aadf2b09d1db700d3a7d7b67c165e0223086299d/doc/hooks/versionCheckHook.section.md?plain=1#L1

you would also likely need to add `writableTmpDirAsHomeHook`
