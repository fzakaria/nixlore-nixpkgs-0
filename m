From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 18:53:01 +0000
Message-ID: <451380.rc2479191231@nixpkgs.nixlore.dev>
In-Reply-To: <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2479191231
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -3,63 +3,41 @@
> [...]
> -    # needed for gstreamer https
> -    glib-networking
> -  ]
> -  ++ (with gst_all_1; [
> -    gst-plugins-base
> -    gst-plugins-good
> -    gstreamer
> -  ]);

adwaita and gst is required to make monophony start on non-gnome systems.

Missing `glib-networking` will make streams unable to play with the following exception:
```
19:51 [ERRO] monophony.player: Bus error
Internal data stream error
```

Adding this block back fixes those issues and music does actually play.
