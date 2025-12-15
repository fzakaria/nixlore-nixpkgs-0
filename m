From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: moved to codeberg.org
Date: Mon, 15 Dec 2025 14:24:50 +0000
Message-ID: <471015.c3655918504@nixpkgs.nixlore.dev>
In-Reply-To: <471015@nixpkgs.nixlore.dev>
References: <471015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471015#issuecomment-3655918504
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you should really be testing locally before opening a PR
> 
> I tested it locally and it compiled. But sorry, I didn't actually run the program. I am new to it 😅 I saw that the developer of Polonium moved to Krohnkite. I wanted to test Krohnkite but saw that the project had moved to codeberg.org, so I updated nixpkgs using AI. The AI advised me to move from kpackage to kdePackages, since we are using KDE Plasma 6. I compiled it successfully. After submitting the PR, I am figuring out how Krohnkite works 😄 But I have reverted the other changes.

Strange that it compiled on your machine to be honest, I can only assume it managed to pick up your local kwin install somehow. 

I would strongly advise against using AI for something like this when you don't fully understand what it's doing. It was right to say that the correct thing to do is specify `kdePackages.kpackage` to avoid relying on an alias, but it also told you (I assume) to remove a key dependency of the package. A good rule of thumb that I use is, can I explain and justify this change myself without relying on the AI's own explanation? If not, then try to understand before submitting it and hoping for the best.

Thanks for the changes regardless :)

In any case, it looks like the build is just failing because of `python313-dbusmock`, building locally seems fine. Opened an issue for that here #471037. Not sure of the correct steps now but one of the committers will.
