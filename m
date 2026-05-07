From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/sources: remove absolute path literals
Date: Thu, 07 May 2026 16:26:00 +0000
Message-ID: <514226.c4398975748@nixpkgs.nixlore.dev>
In-Reply-To: <514226@nixpkgs.nixlore.dev>
References: <514226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514226#issuecomment-4398975748
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rebmit 

I'm unable to reproduce your issue. Here is how I tried to reproduce it:

```bash
# Simple Nix Git Repo Setup
mkdir tmp
cd tmp
nix flake init -t github:AmeerTaweel/nix-project-template#no-flakes
nix shell nixpkgs#npins
npins update
exit
git init
git add .
git commit -m "initial commit"
```

Now enter the Nix REPL via `nix repl`:

```
Nix 2.34.6
Type :? for help.
nix-repl> sources = import ./npins/default.nix

nix-repl> pkgs = import sources.nixpkgs-unstable {}

nix-repl> pkgs.lib.commitIdFromGitRepo ./.git
"0e40585feedacd52055a61c98a5ece62330e8648"
```

I'm providing the result of `git fast-export --all` on my simple setup for your convenience.

[git-fast-export.zip](https://github.com/user-attachments/files/27488875/git-fast-export.zip)

This is how you would use this export:

```bash
# Let's say you downloaded `git-fast-export.zip` to the current working directory.
unzip git-fast-export.zip
git init tmp
cd tmp
cat ../git-fast-export | git fast-import
git restore --staged --worktree .
```

I would appreciate it if you could provide such a minimal setup showing the issue your facing.
