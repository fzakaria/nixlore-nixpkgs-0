From: "hungriest-ghost" <hungriest-ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intiface-central: 3.0.0 -> 3.0.4+40
Date: Sun, 24 May 2026 12:56:29 +0000
Message-ID: <506589.c4528731823@nixpkgs.nixlore.dev>
In-Reply-To: <506589@nixpkgs.nixlore.dev>
References: <506589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506589#issuecomment-4528731823
X-GitHub-Login: hungriest-ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this actually work for anyone? It still hung on logo for me, I had to change the wrap args to fix. I could make a PR but idk if it's broken for anyone else. 

```
  nixpkgs.overlays = [
    (self: super: {
      intiface-central = super.intiface-central.overrideAttrs (old: {
        extraWrapProgramArgs = "--set FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR ${placeholder "out"}/app/intiface-central/lib";
      });
    })
  ];
```
