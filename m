From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 20:37:37 +0000
Message-ID: <452948.rc2442592749@nixpkgs.nixlore.dev>
In-Reply-To: <452948.patch.237b3cb5ce61@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.patch.237b3cb5ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442592749
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -421,6 +421,11 @@ Check that two paths have the same contents.
>  
>  : A message that is printed last if the file system object contents at the two paths don't match exactly.
>  
> +`checkMetadata` (boolean)
> +
> +: Whether to fail on metadata differences, such as permissions or ownership.
> +  Defaults to `true`.

Maybe this should default to `stdenv.hostPlatform.isLinux`? Based on your constant usage of it and the justified reasoning in the commit message.
