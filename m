From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: fetch tags reproducibly and allow unstable version package to use `git describe`
Date: Tue, 09 Dec 2025 11:40:44 +0000
Message-ID: <466743.c3631817427@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743#issuecomment-3631817427
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ony I changed the new `fetchTags` interface to an attribute set that looks like
```nix
fetchgit {
  fetchTags = {
    # For the main repo
    "" = [ "tag1" ];
    # For submodule at path/to/nlohmann_json
    "path/to/nlohmann_json" = [ "tag2" "tag3" ];
  };
}
```

Update:
The subpaths no longer have a slash (`/`) prefiix. The subpath for the main repository is now an empty string (`""`).
