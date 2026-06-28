From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacezero: init at 0.86.01
Date: Sun, 28 Jun 2026 00:23:07 +0000
Message-ID: <534278.c4823289867@nixpkgs.nixlore.dev>
In-Reply-To: <534278@nixpkgs.nixlore.dev>
References: <534278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534278#issuecomment-4823289867
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really an expert on X11, but from what I can see something like this should work (I think):
```nix
let
   fonts = makeFontsConf { fontDirectories = [ whatever_fonts ]; };
in
{
  ...
  nativeBuildInputs = [ makeBinaryWrapper ];
  postInstall = ''
    wrapProgram "$out/bin/spacezero" \
      --set-default FONTCONFIG_FILE "${fonts}"
  '';
  ...
}
```
