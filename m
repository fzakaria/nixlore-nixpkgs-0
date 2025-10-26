From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomatez: init at 1.9.0
Date: Sun, 26 Oct 2025 21:17:32 +0000
Message-ID: <455880.rc2464114914@nixpkgs.nixlore.dev>
In-Reply-To: <455880.patch.5ce85efeb2c4@nixpkgs.nixlore.dev>
References: <455880@nixpkgs.nixlore.dev> <455880.patch.5ce85efeb2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455880#discussion_r2464114914
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomatez/package.nix b/pkgs/by-name/po/pomatez/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      hash = "sha256-tmC82r7TzidXEK1i0jSWcuLa9QxgYIKjDLo3HTIbWbU=";
> +    };
> +    patches = [
> +      # It doesn't seem possible to disable it other than patching.
> +      ./0001-disable-auto-update.patch
> +      # The current lockfile doesn't work with yarn "--offline" flag.
> +      # The patch is just the diff after running `yarn install` on clean repo.
> +      ./0002-fixup-yarn-offline.patch

Here's the exact error without the patch:
```
pomatez> error Couldn't find any versions for "@types/react-router-dom" that matches "^5.3.3" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
```
