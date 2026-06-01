From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.7.2 -> 2.8.1
Date: Mon, 01 Jun 2026 22:34:24 +0000
Message-ID: <519210.rc3337546270@nixpkgs.nixlore.dev>
In-Reply-To: <519210.rc3330837972@nixpkgs.nixlore.dev>
References: <519210@nixpkgs.nixlore.dev> <519210.rc3330837972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519210#discussion_r3337546270
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geoclue2/fix-sysusers_dir.patch b/pkgs/by-name/ge/geoclue2/fix-sysusers_dir.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/data/meson.build
> ++++ b/data/meson.build
> +@@ -69,7 +69,7 @@ if get_option('enable-backend')
> +         if systemd.found()
> +             sysusers_dir = systemd.get_variable(pkgconfig: 'sysusersdir')
> +         else
> +-            sysusers_dir = '/usr/lib/sysusers.d'
> ++            sysusers_dir = join_paths(get_option('prefix'), 'usr/lib/sysusers.d')

Possibly, but I honestly don't know enough about Meson to know if this patch is appropriate for upstream. My immediate question is, "Does `prefix = "/"` if not set?". If not, the patch would need to change for upstream.
