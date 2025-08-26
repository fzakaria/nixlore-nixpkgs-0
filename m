From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Tue, 26 Aug 2025 16:12:07 +0000
Message-ID: <436597.rc2301491435@nixpkgs.nixlore.dev>
In-Reply-To: <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2301491435
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    hash = "sha256-HHiWlOYwR+PhfpQlUfuTXUiQ+6w1HATGlmflQvqdNlg=";
> +  };
> +
> +  # generated from https://codeberg.org/tropf/log4brains
> +  patches = [
> +    ./0001-replace-version-check-using-package.json.patch
> +    ./0002-move-nextjs-build-into-temporary-directory.patch
> +  ];

You can also use `fetchpatch2` for these patches. Something like:
```
fetchpatch2 {
  url = "https://codeberg.org/tropf/log4brains/commit/8c7af30fe7377235037c1a385f484f201ecfe063.patch"
  hash = "";
}
```
If you are going to maintain patches on your fork.
