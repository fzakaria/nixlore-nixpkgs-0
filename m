From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 16:45:18 +0000
Message-ID: <559623.c5573578603@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5573578603
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay. So let's go back to bundling, do the `wrapQtApp` thing, and then ship it? #557920 has already been merged.

@wegank Yeah, let's go back to bundling. But, I had to use `dontWrapQtApps` because Qt framework libs were being wrapped as executables which broke things at runtime. I ended up using `wrapProgram` in `postFixup` to try to provide only a single version of Qt at runtime. I had an earlier/proto version of this wrapping work which accidentally included 2 different copies of Qt (`macdeployqt` + our `nix` wrapper) which failed Cocoa initialization. So, the latest commit is what I've landed on, runtime-tested on `x86_64-linux` and `aarch64-darwin` (recorded a small clip to prove hardware and software).

Before merging/shipping: the derivation/`package.nix` looks pretty gross, now, so I'd love recommendations on how to clean it up if it's possible.
