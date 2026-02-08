From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix remote binary name
Date: Sun, 08 Feb 2026 22:40:18 +0000
Message-ID: <488384.rc2779980380@nixpkgs.nixlore.dev>
In-Reply-To: <488384.patch.1d647e7aaf54@nixpkgs.nixlore.dev>
References: <488384@nixpkgs.nixlore.dev> <488384.patch.1d647e7aaf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488384#discussion_r2779980380
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -318,7 +319,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tests = {
>        remoteServerVersion = testers.testVersion {
>          package = finalAttrs.finalPackage.remote_server;
> -        command = "zed-remote-server-stable-${finalAttrs.version} version";
> +        command = "zed-remote-server-${channel}-${finalAttrs.version}+${channel} version";

Why not adding `remoteServerExecName = "...";` in the `let`-`in` block so as to not duplicate its annoying name?
