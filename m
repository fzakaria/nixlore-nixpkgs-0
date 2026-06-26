From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-desktop: init at 1.0.21
Date: Fri, 26 Jun 2026 07:17:40 +0000
Message-ID: <535519.rc3479777439@nixpkgs.nixlore.dev>
In-Reply-To: <535519.patch.4daf8ee6e769@nixpkgs.nixlore.dev>
References: <535519@nixpkgs.nixlore.dev> <535519.patch.4daf8ee6e769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535519#discussion_r3479777439
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-desktop/package.nix b/pkgs/by-name/gi/github-copilot-desktop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    if stdenv.hostPlatform.isLinux then
> +      ''
> +        mkdir -p $out
> +        cd $out
> +        ar x $src
> +        ${zstd}/bin/zstd -d data.tar.zst -o data.tar
> +        tar xf data.tar
> +      ''

On Linux, the install phase extracts the `.deb` directly into `$out` (`cd $out; ar x …`), which will leave packaging artifacts (e.g. `debian-binary`, `control.tar.*`, `data.tar*`) in the output. It also doesn’t explicitly populate `$out/bin` while `meta.mainProgram = "github"`, so consumers may not get an executable on PATH depending on the upstream layout. Prefer extracting in a temp dir and only unpacking the payload into `$out`, then create `$out/bin` symlinks (or fail loudly if the expected binaries aren’t present).
