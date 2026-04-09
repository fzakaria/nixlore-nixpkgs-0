From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 18:25:22 +0000
Message-ID: <506152.c4216511103@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4216511103
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also try `bazelVendorDepsFOD` like in rust example https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/bazel_8/examples.nix#L108 instead of `bazelRepoCacheFOD` (rustc won't be executable with repoCache approach without extra patches)
bazelRepoCache is not patched because it's content-addressed and it may break something if bazel checks hashes, but what's good is it has the potential to be nixified (wrapping each download into nix fetch commands and making rebuilds fast and sharing between packages possible). bazelVendorDeps is auto-patched so should be more likely to work out of the box
