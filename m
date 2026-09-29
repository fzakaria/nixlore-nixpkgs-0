From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: use ocl-icd as the OpenCL loader
Date: Tue, 29 Sep 2026 00:59:34 +0000
Message-ID: <567831.rc4128541318@nixpkgs.nixlore.dev>
In-Reply-To: <567831.rc4123418348@nixpkgs.nixlore.dev>
References: <567831@nixpkgs.nixlore.dev> <567831.rc4123418348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567831#discussion_r4128541318
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix

As you pointed out, the skip relied on an assumption, though not about `latest`. It kept Intel's own chain in the same directory (`libOpenCL.so` -> `libOpenCL.so.1` -> `libOpenCL.so.1.0.0`) and replaced only the real file, assuming every link ends at a file the glob replaces.

I no longer keep the chain, so every `libOpenCL.so*` now links directly to the file of the same name in ocl-icd. If Intel ships a name that ocl-icd lacks, the link dangles and `noBrokenSymlinks` fails the build.

Re-ran the tests in the description with the change, and the results are the same.
