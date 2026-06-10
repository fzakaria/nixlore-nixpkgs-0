From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.62.1 -> 2.63.1
Date: Wed, 10 Jun 2026 10:53:32 +0000
Message-ID: <519824.c4669356345@nixpkgs.nixlore.dev>
In-Reply-To: <519824@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824#issuecomment-4669356345
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld You might want overriding by enabling features on `fastfetch.minimal` rather than disabling features on `fastfetch` to avoid such surprise on rolling the system

```nix
(fastfetch.minimal.override {
  audioSupport = true;
  dbusSupport = true;
  flashfetchSupport = true;
  imageSupport = true;
  openclSupport = true;
  openglSupport = true;
  sqliteSupport = true;
  terminalSupport = true;
  vulkanSupport = true;
})
```
