From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Sat, 16 Aug 2025 01:59:23 +0000
Message-ID: <433178.rc2280128215@nixpkgs.nixlore.dev>
In-Reply-To: <433178.rc2279652501@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.rc2279652501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2280128215
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
> @@ -0,0 +1,22 @@
> [...]
> +-]
> +-dependencies = [
> +-
> +-]
> ++authors = [{ name = "Taras Glek" }]
> ++license = "MIT"
> ++dependencies = []
> +

No, you also have to remove the `classifiers` entry entirely or you get errors complaining that marking license in that way is deprecated.

That's exactly what I had (and why I was using `substituteInPlace`) until I realized that we also had to make the `classifiers` change to get it to build cleanly on `nixos-unstable`.
