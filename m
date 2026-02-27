From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xla: add aarch64-darwin support
Date: Fri, 27 Feb 2026 23:23:53 +0000
Message-ID: <492814.c3975692124@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814#issuecomment-3975692124
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am finding the following differences:
  1. go_sdk: Yours has linux_amd64 packages, mine has darwin_arm64
  2. onednn: Present on Gaetan's, absent on mine
  3. local_config_cuda: Minor differences (.dylib vs .so stubs)

From the `go_sdk/BUILD.bazel` in your tarball:
```
  goarch = "amd64",
  goos = "linux",
  host = "linux_amd64",
```
which leads me to suspect that this build was not run on aarch64-darwin or somehow the builder is confused about what system it should be running on. Did you run these commands via emulation or similar? What type of physical hardware was used? I am tentatively guessing that some platform dependent stuff is sneaking in through nixpkgs-review.
