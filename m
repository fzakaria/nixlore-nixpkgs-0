From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 19:01:42 +0000
Message-ID: <451380.rc2479212037@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2479191231@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2479191231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2479212037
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

You are still missing gst, you need to put the entire block back:
```
Traceback (most recent call last):
  File "/nix/store/irqsgi30s8xsbhkc4g4fqzjaqzcjfagj-monophony-4.1.1/bin/.monophony-wrapped", line 14, in <module>
    gi.require_versions({
    ~~~~~~~~~~~~~~~~~~~^^
    	'Adw': '1', 'Gdk': '4.0', 'Gst': '1.0', 'GstAudio': '1.0', 'Gtk': '4.0'
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    })
    ^^
  File "/nix/store/156zlaf80r49m6vryw7lzpqw8x8sb9vv-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/__init__.py", line 145, in require_versions
    require_version(module_name, module_version)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/156zlaf80r49m6vryw7lzpqw8x8sb9vv-python3.13-pygobject-3.50.0/lib/python3.13/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available
```
