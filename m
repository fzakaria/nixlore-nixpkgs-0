From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lookapp: init at 0.6.13
Date: Wed, 19 Aug 2026 12:41:07 +0000
Message-ID: <554287.rc3813011266@nixpkgs.nixlore.dev>
In-Reply-To: <554287.patch.31dba176c82d@nixpkgs.nixlore.dev>
References: <554287@nixpkgs.nixlore.dev> <554287.patch.31dba176c82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554287#discussion_r3813011266
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    webkitgtk_4_1
> +    gtk3
> +    libsoup_3
> +    glib

`webkitgtk_4_1` is built against GTK4 (see `pkgs/development/libraries/webkitgtk/default.nix:19`), but this derivation pulls in GTK3 and uses `wrapGAppsHook3`. That adds an unnecessary GTK3 dependency to the closure and is inconsistent with other Tauri/WebKitGTK 4.1 packages which use `wrapGAppsHook4` (e.g. `pkgs/top-level/all-packages.nix:888-895`, `pkgs/by-name/ca/cargo-tauri/test-app.nix:14-16`).

Consider switching to `wrapGAppsHook4` and removing the explicit `gtk3` dependency (or replacing it with `gtk4` if something truly needs a direct GTK input).

This issue also appears in the following locations of the same file:
- line 56
- line 78
