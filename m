From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Thu, 12 Mar 2026 08:16:57 +0000
Message-ID: <484423.rc2922980675@nixpkgs.nixlore.dev>
In-Reply-To: <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev> <484423.patch.2c5281616010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#discussion_r2922980675
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -238,6 +238,7 @@ fn fixup_lockfile(
>                  .values_mut()
>              {
>                  if let Some(Value::String(resolved)) = package.get("resolved")
> +                    && !resolved.starts_with("file:")

Should be local also skipped for `Packument fetching`?
