From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Mon, 18 Aug 2025 21:23:47 +0000
Message-ID: <434827.c3198469249@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3198469249
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you pointed `libtensorflow` to the source build in [fb13561](https://github.com/NixOS/nixpkgs/commit/fb13561ac91671eb10016aa97a3c5762aeeab615), which is the part I’m confused about.

Before `tensorflow` was pointing to `tensorflow-build`. I didn't want to change the behavior of this line:
```nix
libtensorflow = python3.pkgs.tensorflow.libtensorflow;
```
so I explicitly changed this instance of  `tensorflow` to `tensorflow-build`.
Anyway, I'm pretty sure `libtensorflow` does not make sense (and might even not exist) with `tensorflow-bin`.
