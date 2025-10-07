From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wb32-dfu-updater: fix broken CMake 4 build
Date: Tue, 07 Oct 2025 20:01:35 +0000
Message-ID: <449615.rc2411758313@nixpkgs.nixlore.dev>
In-Reply-To: <449615.patch.d32084bf5ccb@nixpkgs.nixlore.dev>
References: <449615@nixpkgs.nixlore.dev> <449615.patch.d32084bf5ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449615#discussion_r2411758313
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch b/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch
> @@ -0,0 +1,7 @@
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1,4 +1,4 @@
> +-cmake_minimum_required(VERSION 3.5)

```suggestion
-cmake_minimum_required(VERSION 3.0)
```
Upstream already bumped to 3.5 in https://github.com/WestberryTech/wb32-dfu-updater/commit/34725776e4b21be89e5d4eb0ea83346f26fc5d1f, which technically does fix compat with cmake 4 (but will break again, cmake announced they'd be dropping support for <3.10 soon). So either you fetch that patch, or you adjust the vendored patch here to start from 3.0.
