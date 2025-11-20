From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Thu, 20 Nov 2025 13:58:59 +0000
Message-ID: <462761.rc2546177209@nixpkgs.nixlore.dev>
In-Reply-To: <462761.rc2543362716@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.rc2543362716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2546177209
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix

`callPackage` replaced the `override` attribute on `backendStdenv` and also generally prevents us from using `backendStdenv` (and the attributes on it) from influencing package set construction because of `callPackage`'s auto-args behavior.
