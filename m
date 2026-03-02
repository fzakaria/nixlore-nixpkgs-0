From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prek: 0.3.0 -> 0.3.3
Date: Mon, 02 Mar 2026 17:31:01 +0000
Message-ID: <494497.rc2873736365@nixpkgs.nixlore.dev>
In-Reply-To: <494497.patch.79429c645f8e@nixpkgs.nixlore.dev>
References: <494497@nixpkgs.nixlore.dev> <494497.patch.79429c645f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494497#discussion_r2873736365
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix

Something like this might fix the remaining test issues?

```suggestion
"node"
# Haskell tests require cabal and network access to Hackage
"haskell::local_hook"
"haskell::additional_dependencies"
"haskell::remote_hook"
# Julia tests require network access to package servers
"julia::additional_dependencies"
"julia::local_hook"
"julia::project_toml"
"julia::remote_hook"
# Ruby tests require network access to RubyGems
"ruby::prebuilt_vs_compiled_gems"
"ruby::multiple_gemspecs"
"script"
"check_useless_excludes_remote"
```
