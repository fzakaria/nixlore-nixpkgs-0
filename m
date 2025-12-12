From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino Messenger with no default config (sound off) compared to versions elsewhere.
Date: Fri, 12 Dec 2025 09:02:23 +0000
Message-ID: <469614.c3645568219@nixpkgs.nixlore.dev>
In-Reply-To: <469614@nixpkgs.nixlore.dev>
References: <469614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3645568219
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override it locally for now. Replace `pkgs.dino` with the below:

```nix
(pkgs.dino.overrideAttrs (o: {
  mesonFlags = o.mesonFlags ++ [ (lib.mesonEnable "plugin-notification-sound" false) ];
}))
```

Also, kind of _wild_ that upstream does not provide a way to disable sounds without _recompiling the entire application_ - to me that's a basic feature of a chat app 🤷
