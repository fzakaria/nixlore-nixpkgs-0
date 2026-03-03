From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: 3.0.1 -> 3.8.3
Date: Tue, 03 Mar 2026 20:58:15 +0000
Message-ID: <488435.rc2880447618@nixpkgs.nixlore.dev>
In-Reply-To: <488435.patch.00929285f039@nixpkgs.nixlore.dev>
References: <488435@nixpkgs.nixlore.dev> <488435.patch.00929285f039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488435#discussion_r2880447618
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
> @@ -43,13 +43,14 @@ rustPlatform.buildRustPackage {
>      rm influxdb3_process/build.rs
>    '';
>  
> +  INFLUXDB3_BUILD_VERSION = "3.8.3";

Let's refer to the package version please to avoid having to manually update this.

```suggestion
  env.INFLUXDB3_BUILD_VERSION = finalAttrs.version;
```

This requires changing the top invocation like this

```diff
-rustPlatform.buildRustPackage { /* ... */ }
+rustPlatform.buildRustPackage (finalAttrs: { /* ... */ })
```

Other than that LGTM
