From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: "Failed to authenticate with Quick Unlock: Polkit authorisation failed"
Date: Sun, 22 Nov 2026 20:26:27 +0000
Message-ID: <591817.c7085258861@nixpkgs.nixlore.dev>
In-Reply-To: <591817@nixpkgs.nixlore.dev>
References: <591817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591817#issuecomment-7085258861
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried adding the package to `environment.systemPackages`? Just calling the binary like you're doing in the VM test is not sufficient.

...huh! It hadn't occurred to me that having the package in `users.users.<name>.packages` would be insufficient.

It seems slightly odd to me that the authentication is entirely about the user, not the system, but still needs system-level configuration changes. As best I can tell, that's a limitation of the tools and interfaces though, and not something NixOS/Nixpkgs could work around.

I do wonder if there's some way to make the fix more obvious.  I have KeePassXC installed on my systems using Home Manager, and I imagine there's a reasonable chunk of other users who have a similar setup.  I'm not sure what a good solution there would look like, though.
