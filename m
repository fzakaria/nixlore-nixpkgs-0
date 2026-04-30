From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Thu, 30 Apr 2026 08:45:54 +0000
Message-ID: <510691.rc3166696409@nixpkgs.nixlore.dev>
In-Reply-To: <510691.rc3157736689@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev> <510691.rc3157736689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#discussion_r3166696409
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
> @@ -1,33 +1,66 @@
> [...]
> +    cp ${codexSrc}/codex-rs/node-version.txt "$cargoDepsCopy/source-git-0/node-version.txt"
> +  '';
> +
> +  env = {
> +    RUSTY_V8_ARCHIVE = librusty_v8;
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +    CODEX_BWRAP_SOURCE_DIR = "${codexSrc}/codex-rs/vendor/bubblewrap";

Yes, changed the build-time source to Nixpkgs’ `bubblewrap.src` on Linux. Upstream still prefers a system `bwrap` at runtime when present; this only controls the compiled fallback source.
