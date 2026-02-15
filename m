From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfait: init at 0.4.9
Date: Sun, 15 Feb 2026 03:19:09 +0000
Message-ID: <490556.rc2808440681@nixpkgs.nixlore.dev>
In-Reply-To: <490556.r3803300767@nixpkgs.nixlore.dev>
References: <490556@nixpkgs.nixlore.dev> <490556.r3803300767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490556#discussion_r2808440681
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pake/package.nix b/pkgs/by-name/pa/pake/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cd src-tauri
> +  '';
> +
> +  # Wrap the binary with required environment variables
> +  postInstall = ''
> +    wrapProgram $out/bin/pake \
> +      --prefix GIO_MODULE_DIR : "${glib.out}/lib/gio/modules" \
> +      --prefix GDK_PIXBUF_MODULE_FILE : "${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \

`GDK_PIXBUF_MODULE_FILE` is expected to be a single file path, not a colon-separated search list. Using `--prefix` can produce an invalid value (e.g., `old:.../loaders.cache`). Prefer setting it explicitly (e.g., `--set` / `--set-default`) rather than prefixing.
```suggestion
      --set GDK_PIXBUF_MODULE_FILE "${gdk-pixbuf.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
```
