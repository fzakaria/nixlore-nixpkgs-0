From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchSwiftPMDeps: support binary targets and nested local packages
Date: Fri, 20 Nov 2026 19:24:24 +0000
Message-ID: <590919.rc4646728390@nixpkgs.nixlore.dev>
In-Reply-To: <590919.patch.af5305720dd8@nixpkgs.nixlore.dev>
References: <590919@nixpkgs.nixlore.dev> <590919.patch.af5305720dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590919#discussion_r4646728390
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
> @@ -0,0 +1,103 @@
> [...]
> +
> +jq --raw-output0 '.pins[] | select(.kind == "remoteSourceControl")' < "$stagingResolved" | while IFS= read -r -d "" pin; do
> +  url=$(jq --raw-output '.location' <<< "$pin")
> +  name=$(basename "$url" .git)
> +  rev=$(jq --raw-output '.state.revision' <<< "$pin")
> +  nix-prefetch-git --builder --quiet --fetch-submodules --url "$url" --rev "$rev" --out "$dest/Packages/$name"
> +
> +  if grep -q binaryTarget "$dest/Packages/$name/Package.swift"; then

I don’t suppose there’s a better way to detect binary targets? I’m guessing not. `swift package dump-package` just lists the target by name without indicating it’s a binary target.
