From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intellij-idea: Fix profiler attach not working
Date: Thu, 22 Oct 2026 09:00:43 +0000
Message-ID: <556887.rc4346429344@nixpkgs.nixlore.dev>
In-Reply-To: <556887.patch.5ce5a80266b2@nixpkgs.nixlore.dev>
References: <556887@nixpkgs.nixlore.dev> <556887.patch.5ce5a80266b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556887#discussion_r4346429344
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
> @@ -41,13 +48,37 @@ jetbrains.mkJetBrainsProduct {
> [...]
>      # keep-sorted start
>      lldb
>      musl
>      # keep-sorted end
>    ];
>  
> +  profilerBinaryDirName = profilerBinaryDirNames.${stdenv.hostPlatform.system} or "";
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

Since you are checking `$profilerBinaryDirName` below anyway you could uncondionally have this postFixup.
