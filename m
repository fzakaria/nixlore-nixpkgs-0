From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursive: only flatten once
Date: Thu, 09 Oct 2025 02:49:26 +0000
Message-ID: <449744.c3383857304@nixpkgs.nixlore.dev>
In-Reply-To: <449744@nixpkgs.nixlore.dev>
References: <449744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449744#issuecomment-3383857304
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it for a little bit and testing, I think this is equivalent:

```nix
  listFilesRecursive =
    let
      inherit (builtins) attrValues concatLists mapAttrs readDir;
      recurse =
        dir:
        let
          process =
            name:
            let
              entry = dir + "/${name}";
            in
            type: if type == "directory" then recurse entry else [ entry ];
        in
        concatLists (attrValues (mapAttrs process (readDir dir)));
    in
    recurse;
```

I see even better stats on performance with this.

Note that there are a couple of ways of shaping this; I just picked one of them.
