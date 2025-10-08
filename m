From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: 0-unstable-2022-06-16 -> 0-unstable-2024-12-23
Date: Wed, 08 Oct 2025 07:53:22 +0000
Message-ID: <449772.c3380190925@nixpkgs.nixlore.dev>
In-Reply-To: <449772@nixpkgs.nixlore.dev>
References: <449772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449772#issuecomment-3380190925
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my machines ran into the failed build last night, but I would prefer a different approach to fixing:

* Add `(lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")` to cmakeFlags to fix this build.
* Add a new package `raspi-utils`, using the new version/repo, since that is what raspbian and the rest of the debian family calls the package.
* Remove libraspberrypi and reference the new package in the `throw`.

We could even match debian even more and have subpackages, but I doubt that's super useful:

```
$ sudo apt show raspi-utils
Package: raspi-utils
Version: 20251002-1
[...]
Depends: raspi-utils-core, raspi-utils-otp, raspi-utils-dt, raspi-utils-eeprom, raspinfo (>= 20240402-4)
[...]
Description: Collection of scripts and simple applications
 This is a meta-package that installs all of utilities
```
