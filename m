From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Thu, 30 Jul 2026 20:18:22 +0000
Message-ID: <481379.rc3685972209@nixpkgs.nixlore.dev>
In-Reply-To: <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev> <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#discussion_r3685972209
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -241,6 +242,68 @@ in
> [...]
> +            type = contents.${filename};
> +          in
> +          if type == "regular" && condition filename then
> +            [ subpath ]
> +          else if type == "directory" then
> +            internalFunc subpath
> +          else
> +            [ ]

Should `filename`s of type `"symlink"` and `"unknown"` be silently ignored? What about `throw`ing appropriate errors or optimistically expanding symlinks? If symlinks are intentionally ignored, this should probably be mentioned in the function documentation.
