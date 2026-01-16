From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:27:20 +0000
Message-ID: <480103.rc2698721282@nixpkgs.nixlore.dev>
In-Reply-To: <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698721282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +  # Prepare mutable opt/ for self-update and plugin support
> +  # Auto-deploy whenever `unwrapped` store path changes
> +  extraPreBwrapCmds = lib.optionalString enableUpdates ''
> +    read -r DEPLOYED_PATH < "${storePathFile}" 2>/dev/null || DEPLOYED_PATH=""
> +
> +    if [ "$DEPLOYED_PATH" != "${unwrapped}" ]; then
> +      echo "${pname}: new ${appname} installation detected"
> +      echo "${pname}: deploying ${unwrapped}/opt/${appname} to ${deployPath}/opt/${appname}..."

```suggestion
      echo "pixinsight: new PixInsight installation detected"
      echo "pixinsight: deploying ${unwrapped}/opt/PixInsight to ${deployPath}/opt/PixInsight..."
```
