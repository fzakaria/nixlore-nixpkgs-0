From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeffects: 7.2.5 -> 8.0.3
Date: Tue, 11 Nov 2025 16:40:40 +0000
Message-ID: <460185.c3517802513@nixpkgs.nixlore.dev>
In-Reply-To: <460185@nixpkgs.nixlore.dev>
References: <460185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460185#issuecomment-3517802513
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work instead (no need for libplasma that was an incorrect guess):

```
  QML_IMPORT_PATH = lib.makeSearchPath qtbase.qtQmlPrefix [
    kirigami
  ];
```

I've confirmed it builds locally with that and without the patch removing the requirement. It seems to me like qtHostPathHook should probably be setting QML_IMPORT_PATH at build time but this works for an easyeffects-local fix.
