From: "adamcik" <adamcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use production channel
Date: Tue, 01 Sep 2026 08:12:40 +0000
Message-ID: <558549.c5490970140@nixpkgs.nixlore.dev>
In-Reply-To: <558549@nixpkgs.nixlore.dev>
References: <558549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558549#issuecomment-5490970140
X-GitHub-Login: adamcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to suggest something like the following, I just need to see if it actually works first

```
postInstall = ''
  wrapProgram $out/bin/opencode \
    --run '
      data_home="''${XDG_DATA_HOME:-$HOME/.local/share}"
      legacy="$data_home/opencode/opencode-stable.db"
      canonical="$data_home/opencode/opencode.db"

      if [ -e "$legacy" ] && [ ! -e "$canonical" ]; then
        echo "Detected legacy nixpkgs OpenCode database at $legacy; continuing to use it for compatibility. See https://github.com/NixOS/nixpkgs/pull/558549 for migration instructions." >&2
        export OPENCODE_DB="opencode-stable.db"
      fi
    '
'';
```
