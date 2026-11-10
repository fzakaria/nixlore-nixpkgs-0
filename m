From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 10 Nov 2026 13:54:48 +0000
Message-ID: <548520.rc4525686308@nixpkgs.nixlore.dev>
In-Reply-To: <548520.patch.3f59d3e721f7@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.patch.3f59d3e721f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4525686308
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  env = {
> +    XTOOL_VERSION = finalAttrs.version;
> +    # use the nixpkgs libraries instead of downloading prebuilt xcframeworks
> +    XTL_SYSTEM_LIBRARIES = "1";
> +  };
> +
> +  # swift test needs Xcode's XCTest on macOS
> +  doCheck = !stdenv.hostPlatform.isDarwin;

```suggestion
  doCheck = true;
```

The default `swiftpmCheckPhase` on Darwin will run Swift Testing tests while ignoring XCTest tests. It’s not complete coverage, but it’s better than no coverage.
