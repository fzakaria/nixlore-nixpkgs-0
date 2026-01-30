From: "elezar" <elezar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: Revert nvidia container runtime to fix broken `--gpus all` support on NixOS 25.11
Date: Fri, 30 Jan 2026 15:52:07 +0000
Message-ID: <485166.c3824419274@nixpkgs.nixlore.dev>
In-Reply-To: <485166@nixpkgs.nixlore.dev>
References: <485166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485166#issuecomment-3824419274
X-GitHub-Login: elezar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe as a comment: The primary change when moving from v1.17.x to v1.18.x of the NVIDIA Container Toolkit is that the DEFAULT mode for the `nvidia` runtime is now to generate an in-memory CDI spec for requested device and apply these modifications to the container.

We also added a systemd service to generate CDI specs on package installation (which is probably out of scope for nixos).

Given that NixOS already has support for GENERATING CDI specs (see https://github.com/NixOS/nixpkgs/pull/461949/changes#diff-59f3c892b7c6e666280fb65c0da14db54bf0ea142068fc64cd9313e7556bd292) it may be better to update the `nvidia-container-runtime` config to use the `cdi` runtime mode -- or switch to `legacy` mode which would be equivalent to the v1.17.9 mode.
