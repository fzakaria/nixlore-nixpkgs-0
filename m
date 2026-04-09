From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 08:29:26 +0000
Message-ID: <506152.c4212745203@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4212745203
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"No such file or directory" is most likely missing dynamic library or interpreter, so usual nixos compatibility. Target is `@@rules_java+//toolchains:platformclasspath` which also was suffering from ijar issue

You can try selecting nixpkgs ("local") jdk like in examples/ https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/bazel_8/examples.nix#L35 It didn't work for ijar so wasn't enough on itself.

One more thing that may work is `"--action_env=LD_LIBRARY_PATH=${lib.makeLibraryPath [stdenv.cc.cc zlib] }"` or similar depending on which dynamic libraries are missing

Couple more debugging tools: bazel flag `--verbose_failures`, then also nixpkgs `breakpointHook` + bazel flag `--sandbox_debug` should allow you entering build env and rerunning failed command, inspect binaries etc. Trying to build target outside of derivation may also be an option, but this is a different environment and may succeed where stricter derivation sandbox fails
