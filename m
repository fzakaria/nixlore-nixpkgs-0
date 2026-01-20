From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Tue, 20 Jan 2026 12:12:33 +0000
Message-ID: <479132.rc2708094862@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2708094862
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    chmod -R u+w node_modules packages
> +    patchShebangs node_modules
> +    patchShebangs packages/desktop/node_modules
> +
> +    mkdir -p packages/desktop/src-tauri/sidecars
> +    cp ${opencode}/bin/opencode packages/desktop/src-tauri/sidecars/opencode-cli-${stdenv.hostPlatform.rust.rustcTarget}
> +  '';
> +

```suggestion

  postInstall = ''
    wrapProgram $out/bin/OpenCode \
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${lib.makeSearchPath "lib/gstreamer-1.0" gst-libs}" \
      --set GDK_BACKEND x11
  '';

```
