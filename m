From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: needs cleanup
Date: Mon, 03 Aug 2026 15:34:36 +0000
Message-ID: <548265.c5168471469@nixpkgs.nixlore.dev>
In-Reply-To: <548265@nixpkgs.nixlore.dev>
References: <548265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548265#issuecomment-5168471469
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try removing the pip and pipx requirements with `sed` in the `postPatch` phase because iirc pip is implicit in the build environment.
```nix
postPatch = ''
      sed --in-place '/pipx>=1.5/d; /pip>=24.0/d' pyproject.toml
'';
```

Also there's an option `dontCheckRuntimeDeps` that can be set to true but it depends on whether you want to include any of the runtime dependencies.
