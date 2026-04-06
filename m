From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 21:43:15 +0000
Message-ID: <494583.c4195176699@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4195176699
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I understand what is happening. Ceph declares in its root `CMakeLists.txt` file the following:
```cmake
cmake_minimum_required(VERSION 3.16)
```
In CMake 3.21, policy CMP0126 was introduced (https://cmake.org/cmake/help/v4.3/policy/CMP0126.html#policy:CMP0126). Because 3.16 < 3.21, CMake will use the `OLD` behavior, which is as follows:

> The OLD behavior removes any normal variable of the same name from the current scope in the following situations:
>
> - No cache variable of that name existed previously.
> - **A cache variable of that name existed previously, but it had no type. This can occur when the variable was set on the command line using a form like cmake -DMYVAR=blah instead of cmake -DMYVAR:STRING=blah.**
> - The FORCE or INTERNAL keywords were used when setting the cache variable.

Because using `"-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"` doesn't declare a type for the variable, [this instruction](https://github.com/ceph/ceph/blob/489fcd2a2b26616f5b401fac55b4b2be21f2525f/systemd/CMakeLists.txt#L9-L10) unsets the previously declared value by the `pkg_get_variable(SYSTEMD_SYSTEM_UNIT_DIR "systemd" "systemd_system_unit_dir")` instruction (also, see the note under https://cmake.org/cmake/help/v4.0/command/set.html#cache).

You can confirm this by using `"-DCMAKE_POLICY_DEFAULT_CMP0126=NEW" "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"`. It will fail.

But if the cache variable has a type (which is the case when using "-DSYSTEMD_SYSTEM_UNIR_DIR:PATH=..."), it won't unset the previously set value in `pkg_get_variable(...)`, and, as such, that value will be used for the installation of the system units.

Therefore, our solutions are as follows:

1. patch the `systemd/CMakeLists.txt` file so that it checks if the `SYSTEMD_SYSTEM_UNIT_DIR` variable is defined **before** executing `pkg_get_variable(...)`
2. OR keep using "-DSYSTEMD_SYSTEM_UNIT_DIR" without a type
