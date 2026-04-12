From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sun, 12 Apr 2026 10:50:03 +0000
Message-ID: <507286.c4231339376@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4231339376
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do agree we should keep things as simple as we can. I feel that this would reduce the maintainer burden a lot on patching all Anki addons that require writing to user_files. I have personally packaged a few addons in my own flake that benefit from this, which I haven't upstreamed yet because of the fact that it crashes when writing to user_files. As you said, there is no single API function, meaning that we have to hunt for all cases where an Anki addon is writing to user_files and implement the method that config.json is using. AFAIK, user_files are just files with no api so the only main interaction with them is reading and writing. Since this only modifies writes to user_files, it fixes what would've caused an addon to crash anyway. So I see no particular downside to it except for maintaining an extra ~20 lines of code in total compared to the extra effort of maintaining patches that implement the config.json method and hunting for all writes to user_files for every addon that requires it.

So far the amount of anki addons packaged on nixpkgs is small, so I think it would be beneficial to make this change now while we can still test and fix (none for what I use) the functionality of addons easily to reduce the amount of hurdles that people have to go though to package an addon which have at least discouraged me from upstreaming a few. To be honest, right now I don't see that much benefit of using nix for Anki as many addons aren't packaged yet and packaging them has been a real painful experience, either being broken or requiring lots and lots of patches. Making Contanki work took me hours, requiring me to go through and read large amounts of source code and documentation to understand how it works and where to patch. I have questioned multiple times whether this was worth it at all, considering the usual experience is only pasting a code and everything working normally. With this change, the patch is very trivial, and I think it will make other plugins that use user_files much easier to package.

Sorry for the long write-up and small rant, but I hope you can understand the pain that we have to go through for addons like Contanki. I hope you can reconsider, as I think this will greatly benefit the nixpkgs Anki ecosystem. Thank you
