From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Thu, 23 Jul 2026 10:41:39 +0000
Message-ID: <535285.rc3637463472@nixpkgs.nixlore.dev>
In-Reply-To: <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3637463472
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +      --replace-fail 'list(_find_sibling_cli("esphome"))' '["${lib.getExe pythonPackages.esphome}"]' \
> +      --replace-fail 'list(_find_sibling_cli("esptool"))' '["${lib.getExe esptool}"]'
> +
> +    substituteInPlace esphome_device_builder/controllers/version_history/git_repo.py \
> +      --replace-fail 'shutil.which("git")' '"${lib.getExe git}"'
> +
> +    substituteInPlace tests/controllers/version_history/test_git_repo.py \
> +      --replace-fail 'shutil.which("git")' '"${lib.getExe git}"'

We'd probably be fine with `gitMinimal` here.
