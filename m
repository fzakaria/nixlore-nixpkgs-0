From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hokum: init at 0.1.3
Date: Thu, 29 Oct 2026 19:32:13 +0000
Message-ID: <580575.rc4416993579@nixpkgs.nixlore.dev>
In-Reply-To: <580575.rc4416427285@nixpkgs.nixlore.dev>
References: <580575@nixpkgs.nixlore.dev> <580575.rc4416427285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580575#discussion_r4416993579
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hokum/package.nix b/pkgs/by-name/ho/hokum/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    install -Dm644 packaging/hokum.service $out/lib/systemd/user/hokum.service
> +    install -Dm644 packaging/app.hokum.Notifications.service \
> +      $out/share/dbus-1/services/app.hokum.Notifications.service
> +
> +    wrapProgram $out/bin/hokum \
> +      --suffix PATH : ${
> +        lib.makeBinPath [
> +          systemd

Yes, `systemctl` is normally available in PATH on NixOS. I added it defensively because upstream invokes it by name to start the user service. In d8892a44494f8ca6eb99835816ce7cace40ea002, I removed systemd from the PATH wrapper and instead patched the upstream `systemctl` calls to an absolute store path, preserving reliable lookup on non-NixOS/restricted PATH setups. `xdg-utils` remains in PATH for upstream’s `xdg-open` calls.
