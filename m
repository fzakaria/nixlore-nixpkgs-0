From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Fri, 03 Apr 2026 19:12:48 +0000
Message-ID: <506152.c4184825978@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4184825978
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a few hours trying to implement the Bazel build pipeline and have concluded for it to be pretty much impossible right now as-is:

- Building Bazel projects with Nixpkgs is in general pretty hard due to the way Bazel operates
- There is `buildBazelPackage` but it does not support Bazel 8
- Bazel 8 support was added by @boltzmannrain in https://github.com/NixOS/nixpkgs/commit/fae41a5ee90b944d3bb461038ccb0fb168373ea6 - it has its own build helper for building bazel packages, but that is pretty limited right now - no package in nixpkgs uses it
- There is nix-gerrit (https://git.lix.systems/lheckemann/nix-gerrit/src/branch/main) which is a pretty sophisticated setup using Bazel, it's using Bazel 7 for building at the moment.
- JetBrains uses its own custom Bazel build using their own [patches](https://github.com/JetBrains/bazel/tree/master). Those patches are applied on the GitHub source tree, not on the "dist" source packages that `bazel_8` needs. Google only supports building Bazel from that "dist" package, trying to do otherwise requires Bazelisk (which is what JetBrains uses) or manually generating all the files Bazel needs to bootstrapping. Maybe Jetbrain's patches are easily adaptable to the "dist" tarball, but I stopped here for now.

And then there's all potential fun things with Jetbrain's own JDK build, the maven repos, etc. Though some of that could actually be easier to deal with with Bazel.

So we probably need to invest quite a bit in the Bazel ecosystem in nixpkgs to get this working. Supposedly Bazel 8 is in theory much easier to work with for Nix than Bazel 7.

@leona-ya @jamesward @gytis-ivaskevicius @tymscar What do you think?

If we don't have anyone able to put in the effort right now I'd suggest we deprecate the -oss packages for now. Or just keep them as-is? idea-oss updates at least, but I have no idea (ha) if the app is actually working as intended.

---

Another (possibly just short-term) solution could be to figure out how to get the jps-bootstrap build for PyCharm working again.
