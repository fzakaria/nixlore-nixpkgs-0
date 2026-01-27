From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Tue, 27 Jan 2026 15:51:41 +0000
Message-ID: <478539.rc2732685277@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2729519006@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2729519006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2732685277
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix

This could work:

```nix
concatLists (
  map (problem:
    optional (problem.condition attrs)
      (lib.nameValuePair problem.kindName problem.value)
  ) automaticProblems
)
```

Unsure if it's worth since it's still multiple traversals and probably about the same amount of allocations

Although I might be missing something, since you're recommending this a couple of times :)
