From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24; cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Tue, 02 Dec 2025 23:38:59 +0000
Message-ID: <467290.rc2583131797@nixpkgs.nixlore.dev>
In-Reply-To: <467290.patch.600857569ede@nixpkgs.nixlore.dev>
References: <467290@nixpkgs.nixlore.dev> <467290.patch.600857569ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467290#discussion_r2583131797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    --replace-fail "/usr/local/bin/start-cosmic-ext-niri" "$out/bin/start-cosmic-ext-niri"
> +
> +    substituteInPlace $out/bin/start-cosmic-ext-niri \
> +    --replace-fail "systemctl" "${systemd}/bin/systemctl" \
> +    --replace-fail "exec bash" "exec ${lib.getExe bash}" \
> +    --replace-fail "/usr/bin/dbus-run-session" "${dbus}/bin/dbus-run-session" \
> +    --replace-fail "/usr/bin/cosmic-session niri" "${lib.getExe cosmic-session} ${lib.getExe niri}"
> +  '';

```suggestion
  postInstall = ''
    substituteInPlace $out/share/wayland-sessions/cosmic-ext-niri.desktop \
      --replace-fail "/usr/local/bin/start-cosmic-ext-niri" "$out/bin/start-cosmic-ext-niri"

    substituteInPlace $out/bin/start-cosmic-ext-niri \
      --replace-fail "systemctl" "${systemd}/bin/systemctl" \
	    --replace-fail "exec bash" "exec ${lib.getExe bash}" \
	    --replace-fail "/usr/bin/dbus-run-session" "${dbus}/bin/dbus-run-session" \
	    --replace-fail "/usr/bin/cosmic-session niri" "${lib.getExe cosmic-session} ${lib.getExe niri}"
  '';
```
We don't enable something here but just don't patch things to actually work
