From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Thu, 12 Mar 2026 08:15:34 +0000
Message-ID: <484423.rc2922974894@nixpkgs.nixlore.dev>
In-Reply-To: <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev> <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#discussion_r2922974894
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs b/pkgs/build-support/node/prefetch-npm-deps/src/parse/mod.rs
> @@ -46,7 +46,7 @@ pub fn lockfile(
>      {
>          let dir = match &pkg.specifics {
>              Specifics::Git { workdir } => workdir,
> -            Specifics::Registry { .. } => unimplemented!(),
> +            Specifics::Registry { .. } | Specifics::Local => unimplemented!(),

maybe we should leave a comment here, why they are unimplemented?
