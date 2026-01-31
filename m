From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sat, 31 Jan 2026 01:32:33 +0000
Message-ID: <483216.r3731219159@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#pullrequestreview-3731219159
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I like this approach, the first time I encountered a codeberg source I was surprised there's no fetcher for it despite the platform being quite popular. It also feels weird to write `fetchFromGitea` for forgejo sources.

Grepped for `domain = "codeberg.org"`, can you also migrate these to `fetchFromCodeberg`? I think a new commit would be preferable:
- pkgs/by-name/xr/xrsh/package.nix
- pkgs/applications/networking/browsers/librewolf/src.nix
- pkgs/by-name/go/gotosocial/package.nix
- pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix

In your last commit, what is the reason for the second sed call, shouldn't the first one catch trivial instances? I wonder if it can introduce other issues: what if a package has a codeberg source AND non-codeberg gitea source (e.g. a subpackage in the same file)?
```fish
for i in (rg 'fetchFromGitea \{\n *domain = "codeberg.org";' --multiline --files-with-matches)
    sed -z 's/fetchFromGitea {\n *domain = "codeberg.org";/fetchFromCodeberg {/g' $i > $i.tmp && mv $i.tmp $i
    sed -i 's/fetchFromGitea/fetchFromCodeberg/g' $i
end
```

(Slightly related: in another PR `programs.forgejo-actions-runner`module would be nice that acts as `programs.gitea-actions-runner` with `programs.gitea-actions-runner.package = pkgs.forgejo-runner`, what do you think?)
