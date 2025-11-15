From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnomeExtensions: GIRepository fixes
Date: Sat, 15 Nov 2025 16:56:20 +0000
Message-ID: <461784.rc2530008216@nixpkgs.nixlore.dev>
In-Reply-To: <461784.patch.3f13f58cba2d@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev> <461784.patch.3f13f58cba2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784#discussion_r2530008216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
> @@ -22,8 +22,8 @@ index ee8c3a9..ca72885 100644
>   
>   import * as Util from "resource:///org/gnome/shell/misc/util.js";
>   
> -+GIRepository.Repository.prepend_search_path('@gtop_path@');
> -+const GTop = (await import("gi://GTop")).default;
> ++GIRepository.Repository.dup_default().prepend_search_path('@gtop_path@');
> ++const GTop = (await import("gi://GTop?version=2.0")).default;

Here too.
