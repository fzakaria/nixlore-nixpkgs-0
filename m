From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Wed, 23 Jul 2025 12:43:45 +0000
Message-ID: <426511.rc2225477882@nixpkgs.nixlore.dev>
In-Reply-To: <426511.rc2224152689@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.rc2224152689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2225477882
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-XEXvAAnktr7gfk3y8kLtrVmg0slx5wc4dCCWT2r+Wj0=";
> +  };
> +
> +  cargoHash = "sha256-COuHTjEy/VkfVd2/kjTKw1kiJI0XC72TEXaS8lVXsAQ=";
> +
> +  nativeBuildInputs = [
> +    cmake

`cargoHash` is needed because the following error occurs if I remove it:
```
error: cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set
```

`cmake` is needed because the following error occurs if I remove it:
```
  --- stderr

  thread 'main' panicked at /build/rustdress-0.5.2-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  failed to execute command: No such file or directory (os error 2)
  is `cmake` not installed?

  build script failed, must exit now
```
