From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Thu, 22 Oct 2026 17:02:01 +0000
Message-ID: <576960.c6346475502@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6346475502
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this landed, I couldn't build `chromium-unwrapped-156.0.8078.47` from source because two `fetchFromGitiles` sources return 404 from `chromium.googlesource.com`'s `+archive` endpoint:

| path | rev |
|---|---|
| `src/third_party/clang-format/script` | `9f796802e5d633c96dbe97e0b6683d5e62594f9f` |
| `src/third_party/search_engines_data/resources` | `5dc9f1afd38a8ac2b26b1972eb4fc1bbd5754e8c` |

The PR itself is fine. Both revs match upstream's `DEPS` for 156.0.8078.47, both commits exist, and both reproduce the hashes in `info.json` exactly.

I think that Gitiles is the problem. It 404s on both `+archive` and `/+/<sha>` for these commits, even though `5dc9f1af` is the current `HEAD` of `search_engines_data.git`. Hydra will probably hit the same thing until gitiles recovers.

If anyone needs to build in the meantime, seeding the store over git produces the identical fixed-output paths, which let me build my system.
```bash
seed() { # url rev
  local d; d=$(mktemp -d)
  git -C "$d" init -q
  git -C "$d" fetch -q --depth=1 "$1" "$2"
  mkdir "$d/out"
  git -C "$d" archive FETCH_HEAD | tar -x -C "$d/out"
  nix store add --name source "$d/out"
}
seed https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git 9f796802e5d633c96dbe97e0b6683d5e62594f9f
seed https://chromium.googlesource.com/external/search_engines_data.git 5dc9f1afd38a8ac2b26b1972eb4fc1bbd5754e8c
```
