From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sun, 04 Oct 2026 14:08:11 +0000
Message-ID: <513484.rc4177999956@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r4177999956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/gimp-testing-scriptfu-path.patch b/pkgs/applications/graphics/gimp/gimp-testing-scriptfu-path.patch
> @@ -0,0 +1,18 @@
> [...]
> +@@ -214,9 +214,11 @@ gimp_config_build_data_path (const gchar *name)
> +   if (g_getenv ("GIMP_TESTING_ABS_TOP_SRCDIR"))
> +     /* Unit-testing mode: the source directory is where data is found. */
> +-    return g_strconcat (g_getenv ("GIMP_TESTING_ABS_TOP_SRCDIR"),
> +-                        G_DIR_SEPARATOR_S, "data",
> +-                        G_DIR_SEPARATOR_S, name,
> +-                        NULL);
> ++    return g_strconcat ("${gimp_dir}", G_DIR_SEPARATOR_S, name,

How does this even work? It looks like we are just prepending a build prefix to an absolute path.
