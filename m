From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Sat, 19 Jul 2025 07:17:08 +0000
Message-ID: <426525.rc2217187175@nixpkgs.nixlore.dev>
In-Reply-To: <426525@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2217187175
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/ffmpeg.patch b/pkgs/by-name/ph/phira/ffmpeg.patch
> @@ -0,0 +1,119 @@
> [...]
> +-    let libs_dir = std::env::var("PRPR_AVC_LIBS").unwrap_or_else(|_| format!("{}/static-lib", std::env::var("CARGO_MANIFEST_DIR").unwrap()));
> +-    let libs_path = Path::new(&libs_dir).join(std::env::var("TARGET").unwrap());
> +-    let libs_path = libs_path.display();
> +-    println!("cargo:rustc-link-search={libs_path}");
> +-    println!("cargo:rustc-link-lib=z");
> +-    println!("cargo:rerun-if-changed={libs_path}");
> ++    for lib in ["libavformat", "libavcodec", "libavutil", "libswscale", "libswresample"] {
> ++        pkg_config::Config::new().statik(false).probe(lib);

```suggestion
+        let _ = pkg_config::Config::new().statik(false).probe(lib);
```

phira> help: use `let _ = ...` to ignore the resulting value
phira>   |
phira> 5 |         let _ = pkg_config::Config::new().statik(false).probe(lib);
phira>   |         +++++++
phira>
