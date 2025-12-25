From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-gamble: fix nix-update
Date: Thu, 25 Dec 2025 08:17:03 +0000
Message-ID: <473933.rc2646717243@nixpkgs.nixlore.dev>
In-Reply-To: <473933.patch.c15650c3e17f@nixpkgs.nixlore.dev>
References: <473933@nixpkgs.nixlore.dev> <473933.patch.c15650c3e17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473933#discussion_r2646717243
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -33,14 +29,13 @@ rustPlatform.buildRustPackage {
>      "--skip=git_time_keeper::white_box::lock_file::create_as_many_as_lock_files_when_starting_several_times"
>    ];
>  
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ gitMinimal ]}" ];

This won't apply to anything
