From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Thu, 08 Jan 2026 20:50:55 +0000
Message-ID: <477198.rc2673857502@nixpkgs.nixlore.dev>
In-Reply-To: <477198.patch.e8bb6bb879d6@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev> <477198.patch.e8bb6bb879d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198#discussion_r2673857502
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/system-plugins-env.patch b/pkgs/by-name/op/openrgb/system-plugins-env.patch
> @@ -0,0 +1,23 @@
> [...]
> ++    | Allow setting a system plugin directory during runtime,   |
> ++    | e.g. by Nixpkgs' `withPlugins` wrapper.                   |
> ++    \*---------------------------------------------------------*/
> ++    const char* system_plugins_dir = std::getenv("OPENRGB_SYSTEM_PLUGIN_DIRECTORY");
> ++    if(system_plugins_dir && *system_plugins_dir)
> ++    {
> ++        ScanAndLoadPluginsFrom(system_plugins_dir, true);
> ++    }

Reading a plugin directory from an environment variable allows us to do `wrapProgram --set` in the `withPlugins` wrapper. Without this, adding plugins means we need to recompile with extra preprocessor `DEFINES`.

I've kept this patch minimal and simple for nixpkgs. If upstreamed, we'd probably want to restructure things slightly so that the env-var being defined causes the defined constant to be ignored, or maybe introduce a CLI flag instead.
