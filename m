From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:28:26 +0000
Message-ID: <567569.rc4295729674@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288232188@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288232188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295729674
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
> +    # fetchurl yields a tarball, not a loadable module directory.
> +    mkdir -p $out/lib/context-mode/node_modules/zod
> +    tar -xzf ${finalAttrs.passthru.zod} --strip-components=1 -C $out/lib/context-mode/node_modules/zod
> +    # Payload self-references as "context-mode/plugin", resolvable only from
> +    # inside a node_modules directory.
> +    ln -s $out/lib/context-mode $out/lib/context-mode/node_modules/context-mode
> +
> +    # The eight real agent skills (see dontInstallAgentSkills above).

Done
