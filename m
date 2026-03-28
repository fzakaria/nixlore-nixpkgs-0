From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmux: init at 0.60.0
Date: Sat, 28 Mar 2026 08:59:19 +0000
Message-ID: <493537.c4147657826@nixpkgs.nixlore.dev>
In-Reply-To: <493537@nixpkgs.nixlore.dev>
References: <493537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493537#issuecomment-4147657826
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmux ships [Agent Skills](https://github.com/manaflow-ai/cmux/tree/main/skills) in its source repo (`skills/cmux`, `skills/cmux-browser`, `skills/cmux-markdown`). It would be nice to install them to `$out/skills` so users can optionally symlink them into their skills directory.

Since the skills aren't in the DMG, you'd need a separate source fetch:

```nix
let
  skillsSrc = fetchFromGitHub {
    owner = "manaflow-ai";
    repo = "cmux";
    tag = "v${version}";
    hash = "...";
  };
in
# ...
installPhase = ''
  # ...
  mkdir -p $out/skills
  cp -r ${skillsSrc}/skills/cmux{,-browser,-markdown} $out/skills
'';
```
