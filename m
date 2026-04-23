From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] various: remove duplicated `v` prefix in changelog url
Date: Thu, 23 Apr 2026 13:58:25 +0000
Message-ID: <512551.c4305007752@nixpkgs.nixlore.dev>
In-Reply-To: <512551@nixpkgs.nixlore.dev>
References: <512551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512551#issuecomment-4305007752
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All the changelog would be a bit much for my poor firefox to handle :)

As I said earlier, spotting wrong changelogs can be done with `curl`, see e.g:

```sh
nix eval --impure --json --expr '(import ./gh.nix) { pkgs = import ./. {}; }' | jq -r '.[].name' | while read -r name; do
 url=$(nix eval --raw -f . "${name}.meta.changelog" 2>/dev/null);
 if [ -n "$url" ]; then
 echo "$url"
 curl --fail "$url" > /dev/null
 fi;
 done
```

But of course, something a bit more robust can be done.
