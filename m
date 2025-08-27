From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 19:13:07 +0000
Message-ID: <431973.c3229445898@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3229445898
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm needs the following fixes:

- add `rocm-smi` to `rocmtoolkit_joined`
  - this new dep was introduced in https://github.com/pytorch/pytorch/pull/150580
- remove substitutions for `caffe2/CMakeLists.txt`
  - broken paths removed upstream yay!
- add `--replace-fail "find_package(rocm-core CONFIG)" ""` for `cmake/public/LoadHIP.cmake`
  - find_package for rocm-core crashes on ROCm 6.3, but it's ok not to find it. let it fall back to hip_version without crashing by removing it.
  - hopefully temporary, I will try to remove this during the rocmPackages 6.3 -> 6.4 bump
