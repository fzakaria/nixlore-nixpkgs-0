From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.128.0 -> 0.130.0
Date: Fri, 08 May 2026 22:17:41 +0000
Message-ID: <517953.rc3211649550@nixpkgs.nixlore.dev>
In-Reply-To: <517953.rc3211519652@nixpkgs.nixlore.dev>
References: <517953@nixpkgs.nixlore.dev> <517953.rc3211519652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517953#discussion_r3211649550
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

I also tested Darwin builds with:
```
substituteInPlace Cargo.toml \
  --replace-fail 'lto = "fat"' "" \
  --replace-fail 'codegen-units = 1' ""
  ```
and did not hit any linker issues in this version.

It does build faster, but I’m not sure how stable/reliable that will be across future Codex releases, especially considering the previous ARM64 branch range issues on Darwin.
