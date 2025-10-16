From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-dbus: init at 1.4.1
Date: Thu, 16 Oct 2025 00:26:52 +0000
Message-ID: <447197.rc2434266006@nixpkgs.nixlore.dev>
In-Reply-To: <447197.patch.6f059086af1a@nixpkgs.nixlore.dev>
References: <447197@nixpkgs.nixlore.dev> <447197.patch.6f059086af1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447197#discussion_r2434266006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt-dbus/package.nix b/pkgs/by-name/li/libvirt-dbus/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    hash = "sha256-S4QktQmcnTte4XsIcgc5dkA8LjMJaOD2lljS01WT0dk=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace "data/system/meson.build" \
> +      --replace-fail ": systemd_system_unit_dir" ": '$out/lib/systemd/system'"
> +
> +    substituteInPlace "data/session/meson.build" \

```suggestion
      --replace-fail ": systemd_system_unit_dir" ": '$out/lib/systemd/system'" \
```
