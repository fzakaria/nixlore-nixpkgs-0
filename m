From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sat, 11 Apr 2026 20:02:10 +0000
Message-ID: <506150.r4094174122@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4094174122
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @yzhou216, I've revisited what you pointed out about the use of `finalAttrs`. If this is the only issue you see left in my PR, I see two possible options.

Would be happy to hear your thoughts on them.

## Option A: I adopt the `finalAttrs`, and we move on

Simple as that.

## Option B: We look more closely, possibly asking for a third opinion.

I think in the long term, a deeper consideration can be more beneficial for us as professionals.

It seems to me, that you see the relationship between my attributes something like this:

```mermaid
flowchart TB
	subgraph input ["mkDerivation's input"]
		src("src = fetchurl(...)")
	end
	
	subgraph output ["mkDerivation's output"]
		version_out("version")
	end
	
		
	input --> output
	version_out --> src
```

But by definition, the source URL in my package should contain precisely the substring "2026.3" for version 2026.3. And this exact string should be set as an input version passed to `mkDerivation`. 

So, the recursion simply does not occur if we carefully unroll functional relationships between values:

```mermaid
flowchart TB
	subgraph output ["mkDerivation's output"]
		version_out("version")
	end
	
	subgraph input ["mkDerivation's input"]
		version_in("inherit version;")
		src("src = fetchurl(...)")
	end
		
	subgraph let ["let ... in"]
		version_let("version=2026.3;")
	end
	
	let --> input
	version_let --> version_in
	version_let --> src
	input --> output
```

Based on the [Nix best practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec), it is clear that `let ... in` should be preferred over recursive sets `rec {}`.

I also understand that `finalAttrs` is preferred over `rec {}`.

Since `finalAttrs` is still about recursion relationships, I read it as I should still prefer `let in`, because it streamlines definitions.

However, based on what I've read in
https://github.com/NixOS/nixpkgs/issues/315337 and https://github.com/NixOS/nixpkgs/issues/310373,
I've understood that issues might occur if I needed to **override the version** and everything that depends on it, e.g., the source URL.


I can't see any scenario where I would need to override the version, so I'm still puzzled why I need to (potentially) bikeshed `finalAttrs` for my particular package.

Thanks for your attention!
