From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sat, 09 May 2026 16:25:10 +0000
Message-ID: <481379.rc3213424545@nixpkgs.nixlore.dev>
In-Reply-To: <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev> <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#discussion_r3213424545
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -232,6 +231,66 @@ in
> [...]
> +    ```nix
> +    listFilesRecursiveCond ./modules (filename: true)
> +    => [./modules/foo.nix ./modules/nested/_bar.nix ./modules/nested/baz.json]
> +
> +    listFilesRecursiveCond ./modules (filename: lib.hasSuffix ".nix" filename)
> +    => [./modules/foo.nix ./modules/nested/_bar.nix]
> +
> +    listFilesRecursiveCond ./modules (filename: lib.hasSuffix ".nix" filename && !lib.hasPrefix "_" filename)

Yeah, this is basically all I'd want out of `import-tree`. Really nice to see this potentially in nixpkgs lib!
