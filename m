From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Tue, 24 Nov 2026 20:00:18 +0000
Message-ID: <563053.rc4685769327@nixpkgs.nixlore.dev>
In-Reply-To: <563053.patch.fb7ba009b9db@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev> <563053.patch.fb7ba009b9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#discussion_r4685769327
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -757,7 +758,7 @@ let
>            inherit updateScript;
>            tests =
>              mkTests finalAttrs.finalPackage dotnet-sdk
> -            // lib.optionalAttrs (editor && withMono) {
> +            // lib.optionalAttrs ((!useDotnetFromEnv) && editor && withMono) {

Optional nit - no parentheses here.
