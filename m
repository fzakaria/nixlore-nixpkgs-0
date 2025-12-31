From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 06:48:48 +0000
Message-ID: <470517.rc2654902491@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.08e805c5504e@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.08e805c5504e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2654902491
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/main.rs b/pkgs/build-support/node/prefetch-npm-deps/src/main.rs
> @@ -241,6 +330,14 @@ fn main() -> anyhow::Result<()> {
>      let cache = Cache::new(out.join("_cacache"));
>      cache.init()?;
> 
> +    // Collect unique package names for packument fetching
> +    // Extract from lockfile keys like "node_modules/@scope/name" -> "@scope/name"
> +    let package_names: HashSet<String> = packages
> +        .iter()
> +        .filter_map(|p| p.name.rsplit_once("node_modules/").map(|(_, n)| n.to_string()))

Look like this is not working for qwen-code yet. I get a cache mis-match:

```
$ cat /nix/store/rdyv89p30ksn5cickws6apqgq7i173h9-source/package-lock.json | jq -r '.packages | keys[]' | grep react-dom | head -5
  ⎿  node_modules/@types/react-dom
     node_modules/react-dom
     packages/vscode-ide-companion/node_modules/@types/react-dom
     packages/vscode-ide-companion/node_modules/react-dom
```
