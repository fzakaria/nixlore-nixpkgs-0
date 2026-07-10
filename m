From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan loader should filter out non-nixpkgs libraries
Date: Fri, 10 Jul 2026 11:46:16 +0000
Message-ID: <540302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540302
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Background

It is a well-known fact that programs from nixpkgs that require GPU-related
libraries only work out of the box on NixOS. On non-NixOS systems, various
workrounds are needed. Probably the best known is nixGL which relies on
environment variables to set library paths and such. That causes issues when
executing programs from the host system from a wrapped program. So, I found and
alternative approach and developed it as a Home Manager [module].

By avoiding changes to the environment variables, this approach works very well
in most situations. However, I recently learned that the vulkan loader tries
loading a bunch of libraries (given by configuration files describing vulkan
ICDs and layers) and executing code from all of them. This normally is not a
problem because it only keeps those that work on the specific hardware at hand.
However, a user opened [an issue] where an attempt to load a Nvidia library from
the host system causes a crash.

[module]: https://home-manager.dev/manual/26.05/index.xhtml#sec-usage-gpu-non-nixos
[an issue]: https://github.com/nix-community/home-manager/issues/9581

# Proposal

I think the nixpkgs vulkan loader should be patched to ignore those ICD files
and layers that refer to libraries outside the Nix store. However, it should
always read ICD files and layers that are given by the user in environment
variables (e.g. `VK_ICD_FILENAMES`); this allows users to load arbitrary
libraries.

This way, programs from the host OS, which use host's vulkan loader, do not
change behavior, while programs from nixpkgs ignore host libraries by default.

I'm willing to implement this, but I would like buy-in before spending time on
it. Tagging @ralith as package maintainer of `vulkan-loader`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540302
