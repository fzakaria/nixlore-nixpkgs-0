From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sun, 04 Oct 2026 14:45:42 +0000
Message-ID: <513484.rc4178114729@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r4178114729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/gimp-c-test-rpath-env.patch b/pkgs/applications/graphics/gimp/gimp-c-test-rpath-env.patch
> @@ -0,0 +1,7 @@
> +--- a/libgimp/tests/meson.build

Is there an upstream issue? This looks suspicious as well.

Similar thing would have already been handled by https://gitlab.gnome.org/GNOME/gimp/-/commit/a78c41d2a3922610bc66560f1bdf526ffaca05f5?file_path=meson.build#line_0cc1139e3_A1904 were the `subdir('libgimp/tests')` command not on a later line.

But that hack was removed in https://gitlab.gnome.org/GNOME/gimp/-/commit/63ac84b10cf8442dca0c3db6f13c1d61ac8b8060. Would applying that patch fix it?
