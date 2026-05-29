From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Fri, 29 May 2026 22:05:33 +0000
Message-ID: <508573.rc3327130678@nixpkgs.nixlore.dev>
In-Reply-To: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r3327130678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -25,35 +25,41 @@ stdenv.mkDerivation rec {
> [...]
> +    "${if (lib.versionAtLeast version "7.0") then openjdk21_headless else openjdk17_headless}"
> +    "--set-default"
> +    "JAVA_CMD"
> +    "$JAVA_HOME/bin/java"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemd ]}"
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"

```suggestion
    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemd udev ]}"
```
