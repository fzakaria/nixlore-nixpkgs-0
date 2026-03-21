From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Sat, 21 Mar 2026 23:38:21 +0000
Message-ID: <501068.rc2970539488@nixpkgs.nixlore.dev>
In-Reply-To: <501068.rc2970378295@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev> <501068.rc2970378295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#discussion_r2970539488
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rizu/package.nix b/pkgs/by-name/ri/rizu/package.nix
> @@ -0,0 +1,346 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  patches = [
> +    # change all writing to the userdata dir in the installation dir into the love default app data dir
> +    ./writable-userdata.patch

The patch as it is won't be merged upstream because it is a breaking change. A non-breaking change would be to change the userdata dir only if the installation dir is not writable, but then the patch would be a much larger and more complicated one that I don't want to maintain.
