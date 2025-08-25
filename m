From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Mon, 25 Aug 2025 14:34:51 +0000
Message-ID: <434957.r3151247749@nixpkgs.nixlore.dev>
In-Reply-To: <434957@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#pullrequestreview-3151247749
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a ton @qzylinra for this neat solution! I've left some comments, but I like the overall concept.

Urgh, this is annoying. For context:
- https://github.com/dart-lang/pub/issues/4522
- https://github.com/dart-lang/pub/pull/4524

The proposal considers the approach we're taking here:

> Currently this information can be gathered by tracking down all pubspec.yaml files of packages in the package_config.json, parsing them and computing this.

But they implement it the lazy way:

> This is redundant work, as pub get already gathers all this information, reading and parsing all the yaml.

Which may be fair enough for their use case, but it means that Pub's generation relies on all its existing caching and fetching logic to run beforehand, which is unwieldy to use in the Nix sandbox (we used to do this before moving to pub2nix).

That being said, this feature and implementation is fairly well-scoped and isn't a _huge_ maintenance burden. I am a little disappointed that there isn't a formal file format specification like we have for [`package_config.json`](https://github.com/dart-lang/language/blob/main/accepted/2.8/language-versioning/package-config-file-v2.md).
