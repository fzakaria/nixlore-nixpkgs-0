From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 04:55:24 +0000
Message-ID: <453904.r3565605677@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#pullrequestreview-3565605677
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your fixed-point builders look much nicer now. I would think very carefully about what you actually want to be overridable. Currently pretty much everything is. I don't think that's a good idea. The builders do have meanings, and you should enforce that meaning. 

1. Think of what the builder does, and what it may need to do. If users need extra `nativeBuildInputs`, then allow them to append more. Don't allow them to override it completely or else the `buildPhase` will then just fail. The meta blocks should usually be merged. Think of the other items as well. 
2. Think of what shouldn't be overriden. The `buildPhase` where most of the work is done, generally shouldn't as that is the bread and butter. The users can just create pre and post hooks to define their behavior if they want. 


Also the `bleeding into the derivation environment` is just a side-effect of what `excludeDrvArgNames` does. Really the purpose is making sure those attributes are not passed down to the constructor function defined in the `constructDrv` attribute. 

I would also uncondtionally enable `strictDeps` and `__structuredAttrs` as that is also what Nixpkgs wants to enable by default, and since these are new they can force them to be enabled.
