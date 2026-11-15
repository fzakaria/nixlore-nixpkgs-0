From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psutil: Always disable test_heap_info test
Date: Sun, 15 Nov 2026 14:23:07 +0000
Message-ID: <587509.rc4578780998@nixpkgs.nixlore.dev>
In-Reply-To: <587509.patch.4236da5423fb@nixpkgs.nixlore.dev>
References: <587509@nixpkgs.nixlore.dev> <587509.patch.4236da5423fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587509#discussion_r4578780998
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
> @@ -69,10 +69,6 @@ buildPythonPackage (finalAttrs: {
>      "sensors_temperatures"
>      "user"
>      "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
> -  ]
> -  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> -    # Asserts that glibc holds live mmap'ed chunks, which depends on the allocation pattern.
> -    # Fails on aarch64-linux: assert 0 > 0 (mmap_used)
>      "test_heap_info"

```suggestion
    "test_heap_info" # depends on exact allocation pattern
```
a small comment so no one accidentally removes this later would be great

other than that, this looks great, thanks! sorry i didn't see it earlier, didn't get notified when the pr was linked to the issue
