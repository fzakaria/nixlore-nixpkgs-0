From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Fri, 08 Aug 2025 21:55:24 +0000
Message-ID: <431307.c3169396168@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3169396168
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's really no reason it shouldn't be. Except that we haven't done it yet.

Indeed, Qt6 is properly supported. I looked across Issues and PRs and have found that to be the case. So, I decided to look at the project's CMake lists again. That's when I realised two things.
1. There's no need to add `kguiaddons` to Darwin because the project uses it for Wayland-specific purposes. I thus wrapped it as a built input that only gets passed if the platform is **not** Darwin. That got the project to actually build. Until it failed at the very end due to `codesign` error, which is the second issue.
2. When comparing building from v12 to v13, the developers have added signing to the package. This led to the failure to build, since codesign was not present in the environment. Honestly, I am not entirely sure if and what tools in Nix exist to address this beyond `darwin.sigtool` (which hasn't received meaningful updates since 2022). Given that the previous version of the package did not have this, I patched it out in the new version as well.

TLDR after going through the steps above I have gotten the package to build and run as seen in the image below (in a moment of excitement I took the screenshot with Flameshot as seen below). I will tidy up the mess over/after the weekend and then commit those changes as well.

Flameshot on aarch64-darwin
https://github.com/user-attachments/assets/3d4767a7-d04b-4264-872e-ccef024187bb

That leaves me with one question for now: Is it worth opening an issue over at Flameshot given the relatively convoluted patching of CMakeLists it takes to package the app in Nixpkgs? Or is this common, something you simply have to deal with?

---
P.S: I forgot the solution also involved adding another package that is not present in Nixpkgs, [QHotKey](https://github.com/Skycoder42/QHotkey)
