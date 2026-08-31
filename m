From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Mon, 31 Aug 2026 10:44:02 +0000
Message-ID: <558216.rc3893713979@nixpkgs.nixlore.dev>
In-Reply-To: <558216.patch.6d1c411f17c9@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev> <558216.patch.6d1c411f17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#discussion_r3893713979
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installAgentSkills/setup-hook.sh b/pkgs/by-name/in/installAgentSkills/setup-hook.sh
> @@ -0,0 +1,75 @@
> [...]
> +  if [ -e "$destdir/$1" ]; then
> +    nixErrorLog "error: $destdir/$1 already exists"
> +    exit 1
> +  fi
> +
> +  nixInfoLog "installing skill $1"
> +  mkdir -p "$destdir"
> +  cp -RL "$1" "$destdir"

The guard checks `$destdir/$1`, but `cp` writes by basename: `a/foo` then `b/foo` both target `$destdir/foo` and silently merge.

```suggestion
  local skillName
  skillName="$(basename -- "$1")"
  local destdir="$out/share/skills/${base}"
  local target="$destdir/$skillName"
  if [ -e "$target" ]; then
    nixErrorLog "error: $target already exists"
    exit 1
  fi

  nixInfoLog "installing skill $1"
  mkdir -p "$destdir"
  cp -RL --no-target-directory -- "$1" "$target"
```
