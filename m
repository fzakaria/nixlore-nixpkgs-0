From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Thu, 12 Mar 2026 15:07:14 +0000
Message-ID: <484423.rc2925327392@nixpkgs.nixlore.dev>
In-Reply-To: <484423.rc2922980675@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev> <484423.rc2922980675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#discussion_r2925327392
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -238,6 +238,7 @@ fn fixup_lockfile(
>                  .values_mut()
>              {
>                  if let Some(Value::String(resolved)) = package.get("resolved")
> +                    && !resolved.starts_with("file:")

I don't think this is needed with the simpler approach, as the `file:` packages are filtered out before reaching `fetch_packuments`
