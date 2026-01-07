From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 00:45:39 +0000
Message-ID: <477589.rc2666713332@nixpkgs.nixlore.dev>
In-Reply-To: <477589.rc2666691331@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev> <477589.rc2666691331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#discussion_r2666713332
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
> @@ -68,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "-ljack"
>    ]);
>  
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Accommodate -flto:

> Me neither, I just know they don't build without any workarounds. 😅 Here's the build output of dexed without any lto workarounds: [gist.github.com/magnetophon/1bcc8e2fffec9caeee6b665d3e0adde6](https://gist.github.com/magnetophon/1bcc8e2fffec9caeee6b665d3e0adde6) I don't understand the subject enough to be able to interpret it, maybe you can help.

1. Use `nix log` next time - it will give you cleaner logs.
2. Just explain exactly what you wrote to me now - that this is needed for linking, and add to that what you wrote in the PR first comment. In other words, make it easy for those that'll come after you to get a grasp on the subject without using `git blame` and reaching the PR page - that's what comments are for.
