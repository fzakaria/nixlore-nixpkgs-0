From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: 2.3.2 -> 2.4.0
Date: Mon, 29 Jun 2026 08:14:41 +0000
Message-ID: <534163.rc3490214021@nixpkgs.nixlore.dev>
In-Reply-To: <534163.rc3487865710@nixpkgs.nixlore.dev>
References: <534163@nixpkgs.nixlore.dev> <534163.rc3487865710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534163#discussion_r3490214021
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -36,16 +36,15 @@
> [...]
>  let
>    wxGTK' =
> -    (wxwidgets_3_1.override {
> -      withCurl = true;
> +    (wxwidgets_3_3.override {
>        withPrivateFonts = true;
>        withWebKit = true;
>        withEGL = false;

EGL was an issue with older versions of wx and/or glew packages until they natively implemented wayland support *properly* and stopped relying on compile-time configuration to support x11 xor wayland.
