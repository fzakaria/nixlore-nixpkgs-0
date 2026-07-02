From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: fails to build on aarch64-darwin
Date: Thu, 02 Jul 2026 18:02:01 +0000
Message-ID: <537765.c4869059840@nixpkgs.nixlore.dev>
In-Reply-To: <537765@nixpkgs.nixlore.dev>
References: <537765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537765#issuecomment-4869059840
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work only without sandboxing:

```nix
# darwin.nix
nix.settings.sandbox = "relaxed"

# home.nix

packages = [
(lmstudio.overrideAttrs                                                                                                                                                   
    (old: {                                                                                                                                                                 
         __noChroot = true;                                                                                                                                                    
    }))
]
```

Maybe worth dropping a note in `package.nix` or even adding `__noChroot = isDarwin;` to make it work out of the box?
(Sandbox will work for those who did not explicitly disable it in the system config anyway)
