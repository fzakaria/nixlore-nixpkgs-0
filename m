From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams-for-linux: Appears as electron after launch
Date: Mon, 04 May 2026 08:45:08 +0000
Message-ID: <512444.c4369474795@nixpkgs.nixlore.dev>
In-Reply-To: <512444@nixpkgs.nixlore.dev>
References: <512444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512444#issuecomment-4369474795
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I ended up doing something similar with a local patch:

```nix
(pkgs.teams-for-linux.overrideAttrs (old: {
  nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.yq-go ];
  postPatch = (old.postPatch or "") + ''
    yq -iP '.desktopName = "teams-for-linux.desktop"' package.json
  '';
}))
```

In terms of a more permanent fix, I opened (and then closed lol) an upstream PR into teams-for-linux. I closed it because I came across this PR electron/electron#51424 which seems to revert to the old behaviour of deriving `desktopName` from `name` in `package.json`.
