From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Sun, 27 Sep 2026 16:33:12 +0000
Message-ID: <550774.rc4116090546@nixpkgs.nixlore.dev>
In-Reply-To: <550774.rc4103402303@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.rc4103402303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r4116090546
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    mkdir -p "$packageDir" $out/bin
> +    cp -R node_modules "$packageDir/node_modules"
> +    rm -rf "$packageDir/node_modules/koffi"
> +    cp packages/coding-agent/package.json "$packageDir/package.json"
> +    cp -R packages/coding-agent/dist "$packageDir/dist"
> +    for path in README.md CHANGELOG.md docs examples skills; do
> +      cp -R "packages/coding-agent/$path" "$packageDir/$path"
> +    done

They're runtime data and not only docs. The CLI resolves `docs/`, `CHANGELOG.md` and `skills/` from `PI_PACKAGE_DIR` (`getDocsPath`, `getChangelogPath`, `getBundledSkillsDir` in `packages/coding-agent/src/config.ts`). They're also in upstream's npm files list, so this matches the published package.
