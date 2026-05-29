From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split kate into kate & kwrite
Date: Fri, 29 May 2026 11:27:48 +0000
Message-ID: <524536.c4574384949@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536#issuecomment-4574384949
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Why is it pointless ?

Because it doesn’t solve any problems.

Currently, the kate package has a total of 240kb of binaries - that includes both kate and kwrite. So talking about space reduction obviously makes no sense.

Then the argument was “I only want exactly what I ask for”. This doesn’t hold up either. NixOS is not a “minimal” or “lean” distribution. We generally compile packages with most/all of their dependencies because we are in a bit of a special situation compared to other distros where the user cannot (easily) add those after the fact unless they rebuild the package(s) from source. So you are already getting tons of other things that you have not specifically asked for. What makes these 100kb special?

A third argument was “I don’t want the launcher to appear”. As I mentioned in the linked issue, that is trivially solved by writing a .desktop file with Hidden=true. And you can do this easily with (pkgs.formats.ini {}).generate <name> <attrs> in a declarative manner so it is solved for all your machines and users once and for all.

Remember, everything in nixpkgs carries a maintenance burden and as with everything in life, it’s a matter of choosing where effort is allocated.

This suggestion is here to improve nix ability to customize precisely ones configuration.

Nobody is stopping you from customizing things either in your own fork or through an overlay in your configuration. You can easily apply your own changes there.

But yes, there are a great many things where we as a project have decided that certain things are in a certain way. Customization without any clear benefit is not a goal.

Okay, I’m new to developing/maintaining nix packages, so I don’t know what options I have to do what I wanted to. I saw very briefly the
possibility to “patch”… Would it be better ? How would you do it if you had to ? What can I do to make it better ?

With a change that has little chance of making it upstream, I would handle this in an overlay in my local configuration.

Otherwise, take a look at the kde gear generator scripts and customize accordingly. I think the assumption of “one source package, one output” is a pretty hard one, so you might have to spend some effort adjusting the scripts and there is little chance that that change will be accepted given that it doesn’t solve any problems.
