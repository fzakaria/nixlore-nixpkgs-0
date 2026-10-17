From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:42:58 +0000
Message-ID: <574002.rc4304206283@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304206283
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
> @@ -0,0 +1,172 @@
> [...]
> ++      if (!maybePath.has_value()) continue;
> ++
> ++      const std::filesystem::path path = maybePath.value();
> ++      const auto clang = path.parent_path() / "clang";
> ++
> ++      if (exists(clang)) {
> ++        const auto realClang = canonical(clang);
> ++        const auto flagFilePath = realClang.parent_path().parent_path() / "nix-support" / flagFileName;

Where is it used? Supposed to be in line 92 I presume?
