From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Mon, 12 Jan 2026 19:54:44 +0000
Message-ID: <472969.rc2683704768@nixpkgs.nixlore.dev>
In-Reply-To: <472969.rc2649337778@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev> <472969.rc2649337778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#discussion_r2683704768
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelbar/package.nix b/pkgs/by-name/ze/zelbar/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  stdenv,

So, I tried that, and while it still works, the final binary is then 3 MiB instead of ~300 KiB, and includes a reference to `zig` which makes the derivatation dependencies almost 1 GiB heavier. I assume that some steps from the CC derivation runs `strip` or similar (I tried `strip` the binary directly but that did not do it). I have not found any zig packages using `NoCC` in nixpkgs, so I would assume the use for the CC stdenv is warranted. What do you think?
