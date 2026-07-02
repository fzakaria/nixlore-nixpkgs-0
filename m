From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostui: 1.3.3 -> 1.3.4
Date: Thu, 02 Jul 2026 11:40:14 +0000
Message-ID: <537763.c4865281640@nixpkgs.nixlore.dev>
In-Reply-To: <537763@nixpkgs.nixlore.dev>
References: <537763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537763#issuecomment-4865281640
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `nixpkgs-review` run failed on `aarch64-darwin` because macOS requires CGO to link against Apple's native MediaPlayer framework (specifically in upstream's `remotes/mpmedia_mac.go`).

I've updated the derivation to perfectly mirror upstream's CI build logic: conditionally disabling CGO and natively patching  `purego` library paths exclusively for Linux, while letting macOS safely fall back to the standard CGO build to satisfy the framework requirements.
