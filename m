From: "iamlyth" <iamlyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: bluraylib changes break aacs
Date: Fri, 05 Jun 2026 01:57:20 +0000
Message-ID: <491989.c4627464658@nixpkgs.nixlore.dev>
In-Reply-To: <491989@nixpkgs.nixlore.dev>
References: <491989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491989#issuecomment-4627464658
X-GitHub-Login: iamlyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found two solutions for myself, I ended up taking the 25.11 version of nix as an input into my flake (I called it stablenix) and then where I set my packages I did this
```
 environment.systemPackages = with pkgs; 
  let
    libbluray = stablenix.libbluray.override {
      withAACS = true;
      withBDplus = true;
      withJava = true;
    };
    myvlc = stablenix.vlc.override { inherit libbluray; };
  in
  [
     myvlc
  ];
```


The other solution I found is that the version found in flatpak also just works great. However I'll leave this thread open until I hear that it's actually resolved but if anyone finds this thread from searching for it I hope these solutions work for you.
