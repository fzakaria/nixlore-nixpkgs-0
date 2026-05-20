From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drawio: The SUID sandbox helper binary was found ...
Date: Wed, 20 May 2026 21:47:32 +0000
Message-ID: <519693.c4502912174@nixpkgs.nixlore.dev>
In-Reply-To: <519693@nixpkgs.nixlore.dev>
References: <519693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519693#issuecomment-4502912174
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 👋 and thanks @ Ben9986 for the ping!

I'm sorry to hear you have an issue using drawio, sadly I couldn't reproduce the issue on NixOS x86 using the commands you provided. As @ Ben9986 mentioned, it's most likely an issue with Ubuntu and AppArmor.

You may try the following fixes:
1. disabling the sandbox (which weakens the app security model): 
    ```bash
    # Source: https://askubuntu.com/a/1512288

   drawio --no-sandbox
   # Or try
   drawio --disable-setuid-sandbox
    ````
2. try to create a custom AppArmor rule, c.f. https://askubuntu.com/a/1528215
3. Try any other solution mentioned in this GitHub issue: `https://github.com/foundryvtt/foundryvtt/issues/11632`

Do you know if the app used to work fine? Also, are you using WSL (it doesn't look so, but just to be sure)?
