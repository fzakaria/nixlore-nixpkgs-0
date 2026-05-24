From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.git
Date: Sun, 24 May 2026 16:35:22 +0000
Message-ID: <523378.c4529356399@nixpkgs.nixlore.dev>
In-Reply-To: <523378@nixpkgs.nixlore.dev>
References: <523378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523378#issuecomment-4529356399
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this is a regression introduced by the bump to v2.54.0 in #512021. It's related to Git's ongoing introduction of Rust (which is why gitMinimal isn't impacted).

Bash one-line reproducer with a quicker build than a regular Git build:

```
nix-store --realise "$(nix eval --raw --apply 'gitMinimal: (gitMinimal.override { doInstallCheck = false; rustSupport = true; }).drvPath' .#pkgsCross.aarch64-multiplatform.gitMinimal)"
```

It looks like this is as simple missing build-time dependency, but I'm unsure what the correct fix looks like. I'm not likely to be able to investigate this one much further in the near future.
