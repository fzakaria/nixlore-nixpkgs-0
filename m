From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 03 Nov 2026 21:33:00 +0000
Message-ID: <548520.rc4460692068@nixpkgs.nixlore.dev>
In-Reply-To: <548520.rc4162033395@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.rc4162033395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4460692068
X-GitHub-Login: reckenrode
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

Sorry, missed this. It only installs products for the main package. I’d suggest opening an issue to extend it to dependencies that have dynamic library products.
