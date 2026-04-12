From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sun, 12 Apr 2026 14:56:35 +0000
Message-ID: <507286.c4231747267@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4231747267
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> user_files are just files with no api so the only main interaction with them are reading and writing... So i see no particular downside of it except for maintaining an extra ~20 lines of code in total compared to the extra effort of maintaing patches that implement the config.json method and hunting for all writes to user_files for every addon that requires it.

File interactions and trying to patch builtin functionality may not be as simple as you imagine. ~~For example, your current patch doesn't work with context managers~~. Beyond that, I was more  talking about how `user_files` is used on  a higher level. This patch is only really helpful for ones that use it like `config.json` (in which case they should just use `config.json`). While maintaining, I've so far seen one add-on that uses `user_files` for large amounts of user provided data that need to be processed before use. The solution was `processUserFiles`. Another used it in a static way that didn't need changes. Another used it for complex state. That use case is incompatible with declarative read-only add-ons, so it wasn't packaged.
I see the merit in your suggestion of using this approach to redirect writes to solve the last case, but it's not a straightforward consideration. Declarative Anki support comes in two parts that aren't always used together. This nixpkgs stuff and the Home Manager module. `user_files` is handled here, but the mutable home directory is handled in Home Manager. The fact that `user_files` sometimes would be declarative, sometimes not, and sometimes a combination complicates things further.
Overall, it's not that I'm entirely opposed to this. It's just that given the already complicated Anki support and the variety of possible use cases out there, I have to be quite careful with what changes are made. So far, add-ons that use `user_files` have needed individual considerations, so crashing until the problem is solved has been an advantage. When only considering this add-on, patching https://github.com/roxgib/anki-contanki/blob/7dbc573144c91a586d51c5c6667ab022dcade5e8/contanki/profile.py#L227 is the obvious simple solution.

> I have personally packaged a few addons in my own flake that benefit from this which i havent upstreamed yet because of the fact that it crashes when writing to user_files. 

Can you send me a list of these, so  I can take a look at them?

> Sorry for the long writeup and small rant but I hope you can understand the pain that we have to go through for addons like contanki. I hope you can reconsider as I think this will greatly benefit the nixpkgs anki ecosystem. Thank you

I certainly understand, since I had to go through much effort when figuring out the best way to create declarative Anki support in the first place; Anki isn't built in a way that favors declarative configuration.
I'm glad you wen through the effort to make this PR and hope the experience you've gained will make it much easier to do similar work in the future. If you're ever stuck on something, I'm happy to help.
