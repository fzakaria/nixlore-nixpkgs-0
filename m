From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Wed, 05 Nov 2025 17:02:48 +0000
Message-ID: <458867.rc2495394325@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#discussion_r2495394325
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/go-default-pie.patch b/pkgs/development/compilers/go/go-default-pie.patch

Swapping from the patch to `GOFLAGS` introduces some extra fragility.  
The patch's approach was automatically not applied if `-race` was passed as it was under that test in `DefaultPIE`, we can't test for that reliably when the test is moved to `go/module.nix` and applied via env.  
Same likely applies if `go` is used to build for cross targets in a way that ignores our wrappers and cross system.
