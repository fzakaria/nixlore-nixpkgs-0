From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.5 -> 2.5.0
Date: Fri, 12 Sep 2025 17:18:31 +0000
Message-ID: <441719.rc2344977021@nixpkgs.nixlore.dev>
In-Reply-To: <441719.patch.e85c602520ab@nixpkgs.nixlore.dev>
References: <441719@nixpkgs.nixlore.dev> <441719.patch.e85c602520ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441719#discussion_r2344977021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -187,6 +187,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=watcher"
>      "--skip=node_unit_tests::_fs_watch_test"
>      "--skip=js_unit_tests::fs_events_test"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

Can we redirect that with libredirect?

see eg https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cassandra-driver/default.nix#L69-L71
