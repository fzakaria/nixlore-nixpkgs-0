From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Fri, 06 Mar 2026 01:22:11 +0000
Message-ID: <468728.rc2893229805@nixpkgs.nixlore.dev>
In-Reply-To: <468728.patch.8a0debedb2cc@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.patch.8a0debedb2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2893229805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +  '';
> +
> +  # Node.js is required to run `server.js`
> +  # Add to `gappsWrapperArgs` to avoid two layers of wrapping.
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : "${addDriverRunpath.driverLink}/lib" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \

```suggestion
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ addDriverRunpath.driverLink libGL ]}" \
```
or 

```suggestion
      --prefix LD_LIBRARY_PATH : "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath [ libGL ]}" \
```
