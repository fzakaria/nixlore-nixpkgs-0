From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kscreen-console: fails because Qt platform plugin "xcb" cannot be loaded
Date: Sun, 09 Nov 2025 00:18:47 +0000
Message-ID: <431908.c3507222062@nixpkgs.nixlore.dev>
In-Reply-To: <431908@nixpkgs.nixlore.dev>
References: <431908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431908#issuecomment-3507222062
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vaibhavsagar Have you tried to use `makeWrapper` with the following?
```nix
  postInstall = ''
    wrapProgram $out/bin/kscreen-console \
      --prefix QT_PLUGIN_PATH : ${with libsForQt5; "${qtbase}/${qtbase.qtPluginPrefix}"}
  ''
```

This was the fix for a old qt package where i had a very similar issue. I hope this will help you
