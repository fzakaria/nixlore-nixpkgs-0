From: "Cadair" <Cadair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: 2.3.2 -> 2.4.0
Date: Sun, 28 Jun 2026 12:28:07 +0000
Message-ID: <534163.rc3487865710@nixpkgs.nixlore.dev>
In-Reply-To: <534163.patch.40b5e243dd42@nixpkgs.nixlore.dev>
References: <534163@nixpkgs.nixlore.dev> <534163.patch.40b5e243dd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534163#discussion_r3487865710
X-GitHub-Login: Cadair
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

I just tested this under wayland and got the following log line in the terminal:
```
[2026-06-28 13:24:42.449439] [0x000077378303ab00] [warning] Wayland detected but wxWidgets has no EGL support (wxHAS_EGL is OFF). Forcing X11 backend.
```
does this need to be true for wayland support?
