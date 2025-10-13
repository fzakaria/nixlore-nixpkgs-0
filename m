From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Mon, 13 Oct 2025 13:12:28 +0000
Message-ID: <451506.c3397481546@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3397481546
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- the reason is because the hook that was disabled has this for cross:

```
            if head -n1 "$f" | grep -q '#!.*'; then
                # Cross-compilation hack: ensure shebangs are for the host
                echo "Rewriting $(head -n 1 $f) to #!@pythonHost@"
                sed -i "$f" -e "1 s^#!@python@^#!@pythonHost@^"
            fi
```

I think this `dont*` flag should not exist because anyone using it breaks cross builds. (I tested for a few other packages using it - all of them fail the same way.)
