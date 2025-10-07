From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Tue, 07 Oct 2025 02:18:04 +0000
Message-ID: <448901.rc2409146710@nixpkgs.nixlore.dev>
In-Reply-To: <448901.rc2405147207@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev> <448901.rc2405147207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#discussion_r2409146710
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  env = {
> +    # Used upstream: https://github.com/atuinsh/desktop/blob/2f9a90963c4a6299bf35d8a49b0a2ffb8a28ee32/.envrc.
> +    NODE_OPTIONS = "--max-old-space-size=5120";
> +  };
> +
> +  preBuild = ''
> +    npm rebuild ts-tiny-activerecord
> +  '';

The reason I moved `tauriBuildFlags` inside `preBuild` is because passing it through an attribute would escape the variable. The current implementation does not pass in the file path, rather the json literal:

```console
# from log
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu --config \{\"bundle\":\{\"createUpdaterArtifacts\":false\}\}
```

It seems to be working though, so you can probably just remove `passAsFile`?
