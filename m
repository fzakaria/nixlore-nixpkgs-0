From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDartApplication: rm passAsFile
Date: Sun, 16 Aug 2026 17:09:51 +0000
Message-ID: <553331.rc3792303094@nixpkgs.nixlore.dev>
In-Reply-To: <553331.rc3792276899@nixpkgs.nixlore.dev>
References: <553331@nixpkgs.nixlore.dev> <553331.rc3792276899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553331#discussion_r3792303094
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -50,7 +50,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
>    strictDeps = true;
>    sourceRoot = "${finalAttrs.src.name}/commet";
>  
> -  pubspecLockFilePath = "../pubspec.lock";
> +  env.pubspecLockFilePath = "../pubspec.lock";

~~Will this work? commet put their `pubspec.lock` in the root directory while the actual code is in the `commet` subdir.
I'm not sure whether changes in this pr can catch the subdir behaviour, ignore this if I got it wrong.~~
Nevermind, I got it now.
