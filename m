From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Sat, 22 Aug 2026 12:34:24 +0000
Message-ID: <555131.rc3836042841@nixpkgs.nixlore.dev>
In-Reply-To: <555131.patch.0b2ee2b7d394@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev> <555131.patch.0b2ee2b7d394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#discussion_r3836042841
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettbox/package.nix b/pkgs/by-name/be/bettbox/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  # Under `__structuredAttrs = true`, passAsFile leaves pubspecLockFilePath empty.
> +  preConfigure = ''
> +    export pubspecLockFilePath=${./pubspec.lock.json}
> +  '';

Try this (see https://github.com/NixOS/nixpkgs/pull/553331):

```suggestion
  env.pubspecLockFilePath = ./pubspec.lock.json;
```
