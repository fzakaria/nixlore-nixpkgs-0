From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:27:49 +0000
Message-ID: <480103.rc2698722969@nixpkgs.nixlore.dev>
In-Reply-To: <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698722969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +      echo "${pname}: deploying ${unwrapped}/opt/${appname} to ${deployPath}/opt/${appname}..."
> +
> +      mkdir -p "${deployPath}"/opt || exit 1
> +      rm -rf "${deployPath}"/opt/${appname} || exit 1
> +      cp -R ${unwrapped}/opt/${appname} "${deployPath}"/opt || exit 1
> +      chmod -R u+w "${deployPath}"/opt/${appname} || exit 1
> +
> +      echo "${unwrapped}" > "${storePathFile}" || exit 1

```suggestion
      mkdir -p "${deployPath}"/opt
      rm -rf "${deployPath}"/opt/PixInsight
      cp -R ${unwrapped}/opt/PixInsight "${deployPath}"/opt
      chmod -R u+w "${deployPath}"/opt/PixInsight

      echo "${unwrapped}" > "${storePathFile}"
```
