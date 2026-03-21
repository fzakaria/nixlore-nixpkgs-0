From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Installation of system with specified root password but with user with no password lead to inability to use sudo in a system
Date: Sat, 21 Mar 2026 12:00:55 +0000
Message-ID: <501702.c4103190285@nixpkgs.nixlore.dev>
In-Reply-To: <501702@nixpkgs.nixlore.dev>
References: <501702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501702#issuecomment-4103190285
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that sudo still requires some password even if user profile doesn't have any. And it doesn't accept neither empty nor root password, if fact you are totally incapable to use sudo command in this case.

But that is correct `sudo` behaviour.

I'm not certain about how you have set up that particular user (I guess you have `hashedPassword = null;` which is the default or `hashedPassword = "";`), but if you want a user to be able to use sudo with their password, they need to have a password assigned or they need to have `NOPASSWD` enabled in the sudo config.

From the setting's documentation:

> If set to an empty string (""), this user will be able to log in without being asked for a password (but not via remote services such as SSH, **or indirectly via su or sudo**)

Emphasis mine.

It won't accept an empty password because the password isn't empty, and it won't support the root password because it checks the user's password. But again, if you have root credentials, you're supposed to use `su`, not `sudo`.
