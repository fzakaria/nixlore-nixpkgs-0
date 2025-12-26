From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 3.1.2-1054 -> 3.1.3-1062
Date: Fri, 26 Dec 2025 21:05:10 +0000
Message-ID: <474422.rc2648668674@nixpkgs.nixlore.dev>
In-Reply-To: <474422.rc2648661558@nixpkgs.nixlore.dev>
References: <474422@nixpkgs.nixlore.dev> <474422.rc2648661558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474422#discussion_r2648668674
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
> @@ -12,17 +12,17 @@
> [...]
> +  build = "1062";
> +  release = "3.1.3";
>    version = "${release}-${build}";
> -  hash = "sha256-WORGZXbq6d3sxGqyG8oZSwcBoVaD3D56t9K6PJoKFsM=";
> +  hash = "sha256-Ci4GwHYTCn7BoEG73WsjxyplCCThSF5uVi39lLVZDXY=";
>  
> -  coreclr-version = "v8.0.16";
> +  coreclr-version = "v8.0.22";

i've just built it with dotnet10 but I am getting a few errors that I don't really know how to fix

```
       > -- Looking for clock_gettime_nsec_np - not found
       > CMake Error: Could not open file for write in copy operation /nix/store/iv950c74znlhswp4ny31bfw7db7gxz7h-source/src/native/minipal/minipalconfig.h.tmp
       > CMake Error: : System Error: Permission denied
       > CMake Error at src/CMakeLists.txt:48 (configure_file):
       >   configure_file Problem configuring file
```

I think this is related to https://github.com/Samsung/netcoredbg/blob/8b8b22200fecdb1aec5f47af63215462d8c79a4b/src/CMakeLists.txt#L48
