From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Thu, 05 Mar 2026 12:53:32 +0000
Message-ID: <496233.c4004853891@nixpkgs.nixlore.dev>
In-Reply-To: <496233@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#issuecomment-4004853891
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @airone01 

You can move `rec {` to `(finalAttrs: {`
and you can remove `"-w"`
Also i think is better to set your git https://codeberg.org/alinnow/searchix repository not the website.
And add changelog too related to : https://codeberg.org/alinnow/searchix/src/branch/main/CHANGELOG.md.
If you can remove :  `meta = with lib; {`

And add :

```
nativeInstallCheckInputs = [
      versionCheckHook
    ];
    doInstallCheck = true;

    passthru = {
      updateScript = nix-update-script { };
    };
```

PS : Sorry for the long list

Best Regards
