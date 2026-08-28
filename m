From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Fri, 28 Aug 2026 19:23:34 +0000
Message-ID: <556081.rc3883422221@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3883422221
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-2QWIpLVIs2vGuMEhewDyihYdDQBz7SsOtfZ6pE67j2Q=";
> +  };
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ]
> +  ++ lib.optional useTLS "-DUSE_TLS=1";

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
  ]
  ++ lib.optional useTLS (lib.cmakeBool "USE_TLS" true);
```
