From: "kabiroberai" <kabiroberai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Fri, 02 Oct 2026 01:18:49 +0000
Message-ID: <548520.rc4162035847@nixpkgs.nixlore.dev>
In-Reply-To: <548520.rc4162033395@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.rc4162033395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4162035847
X-GitHub-Login: kabiroberai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +      --replace-fail '#if os(Linux) || os(Windows) || os(Android)' '#if os(Linux) || os(Windows) || os(Android) || os(macOS)'
> +  '';
> +
> +  # swift test needs Xcode's XCTest on macOS
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  postInstall = ''
> +    # libXADI comes from the xadi dependency, which swiftpmInstallPhase doesn't install

cc also @reckenrode
