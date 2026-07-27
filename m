From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 23:11:16 +0000
Message-ID: <544060.rc3661562572@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3654343087@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3654343087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3661562572
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  postFixup = ''
> +    # Wrap miniweb to pass the webroot
> +    wrapProgram $out/bin/miniweb \
> +      --add-flags "-root $out/share/web"
> +
> +    # Wrap minidoc to pass the base and root paths
> +    wrapProgram $out/bin/minidoc \
> +      --add-flags "-base $out/share/doc/template" \

Why should `minimega` be in the share path? Packages like `ghidra` have a share directory that look like `$out/share/applications`. The content is placed directly into the share directory because the path is already namespaced by the store hash. Am I missing a convention somewhere?
