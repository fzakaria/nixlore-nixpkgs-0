From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 05:52:02 +0000
Message-ID: <470517.rc2654850776@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.08e805c5504e@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.08e805c5504e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2654850776
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -22,6 +23,104 @@ fn cache_map_path() -> Option<PathBuf> {
>      env::var_os("CACHE_MAP_PATH").map(PathBuf::from)
>  }
> 
> +/// Extract the package name from an npm registry tarball URL.
> +/// e.g., "https://registry.npmjs.org/@types/react-dom/-/react-dom-19.1.6.tgz"
> +///    -> Some("@types/react-dom")
> +fn extract_package_name_from_url(url: &Url) -> Option<String> {

Is there a reason we're not just stripping `node_modules/` from the key in the lockfile and using that?
