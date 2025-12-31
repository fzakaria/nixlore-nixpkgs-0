From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 06:07:41 +0000
Message-ID: <470517.rc2654863443@nixpkgs.nixlore.dev>
In-Reply-To: <470517.rc2654846166@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.rc2654846166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2654863443
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -22,6 +23,104 @@ fn cache_map_path() -> Option<PathBuf> {
> [...]
> 
> +/// Extract the package name from an npm registry tarball URL.
> +/// e.g., "https://registry.npmjs.org/@types/react-dom/-/react-dom-19.1.6.tgz"
> +///    -> Some("@types/react-dom")
> +fn extract_package_name_from_url(url: &Url) -> Option<String> {
> +    // Only handle npm registry URLs
> +    let host = url.host_str()?;
> +    if !host.contains("npmjs.org") && !host.contains("npm.") {

That was a clumsy attempt to also match private registries i.e.
`https://npm.pkg.github.com`, but we can also stick to npmjs.org for now.
