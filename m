From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-gamble: fix nix-update
Date: Fri, 26 Dec 2025 02:05:01 +0000
Message-ID: <473933.rc2647394771@nixpkgs.nixlore.dev>
In-Reply-To: <473933.rc2646717243@nixpkgs.nixlore.dev>
References: <473933@nixpkgs.nixlore.dev> <473933.rc2646717243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473933#discussion_r2647394771
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -33,14 +29,13 @@ rustPlatform.buildRustPackage {
>      "--skip=git_time_keeper::white_box::lock_file::create_as_many_as_lock_files_when_starting_several_times"
>    ];
>  
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ gitMinimal ]}" ];

Thanks ! I removed the commit

I didn't see the problem because i have git installed globally

I introduced this because i was thinking that `buildRustPackage` works like `buildPythonApplication` and `buildDotnetModule` but is not ; i'm surprised of this difference
