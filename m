From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: 2.3.2 -> 2.4.0
Date: Mon, 22 Jun 2026 12:39:24 +0000
Message-ID: <534163.rc3452251348@nixpkgs.nixlore.dev>
In-Reply-To: <534163.patch.40b5e243dd42@nixpkgs.nixlore.dev>
References: <534163@nixpkgs.nixlore.dev> <534163.patch.40b5e243dd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534163#discussion_r3452251348
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -36,16 +36,15 @@
> [...]
>    withSystemd ? stdenv.hostPlatform.isLinux,
>    withNvidiaGLWorkaround ? false,
>  }:
>  let
>    wxGTK' =
> -    (wxwidgets_3_1.override {
> -      withCurl = true;
> +    (wxwidgets_3_3.override {

It might be a good idea to reverse the order of the commits.  Currently the first commit fails to eval this package because of `withPrivateFonts`.
