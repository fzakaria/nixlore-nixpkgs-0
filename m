From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: METEOR-GIT: panic - runtime error when executing 'meteor'
Date: Mon, 29 Sep 2025 14:30:05 +0000
Message-ID: <446362.c3347318727@nixpkgs.nixlore.dev>
In-Reply-To: <446362@nixpkgs.nixlore.dev>
References: <446362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446362#issuecomment-3347318727
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some troubleshooting, it appears that something is wrong with the handling of the config file. I have a config.json under ~/.config/meteor/config.json.  If I remove that config file, meteor loads just fine. 

Investigating my config.json:

 ```
bat -p config.json
{
    "showIntro": false,
    "boards": [
        { "name": "NONE" },
        { "name": "RCARCH" },
        { "name": "RCICD" },
        { "name": "OHPAC" },
        { "name": "OHAIPARENT" }
    ]
}
```
This config.json worked before the latest update.  Now, I've found that if I add one more configuration item outside of the 'boards' array, meteor will now run successfully:

```
 bat -p config.json
{
    "showIntro": false,
    "boards": [
        { "name": "NONE" },
        { "name": "RCARCH" },
        { "name": "RCICD" },
        { "name": "OHPAC" },
        { "name": "OHAIPARENT" }
    ],
    "readContributorsFromGit": false
}

```
I would say this is an upstream issue.
