From: "alch-emi" <alch-emi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] passhole, python3Packages.pykeepass-cache: init at 1.10.1 and 2.0.3 respectively
Date: Mon, 10 Nov 2025 03:16:17 +0000
Message-ID: <460216.c3509237970@nixpkgs.nixlore.dev>
In-Reply-To: <460216@nixpkgs.nixlore.dev>
References: <460216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460216#issuecomment-3509237970
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit:**  To summarize the below, I was having some issues with `nixpkgs-review` that I believe were just a product of my own lack of understanding about how `nixpkgs-review` constructs its devshell.  You're welcome to read if you'd like to revisit my struggles, but **this whole comment should be irrelevant now.**

* * *

I'm having a little bit of trouble with `nixpkgs-review` if someone wouldn't mind lending their wisdom:

- When running `nix-build -A passhole` everything is fine
- When running `nixpkgs-review rev init-passhole -p passhole -p python3Packages.pykeepass-cache --sandbox` in my local repository, everything is hunky dory
- When running `nixpkgs-review pr 460216 --sandbox`, the build succeeds review shell is created, but the resulting binary crashes with a python error `ImportError: cannot import name 'etree' from 'lxml'` while trying to run most subcommands.
- The presence of `--sandbox` doesn't seem to affect these results
- I can't figure out how to recreate this error locally for the life of me.  Is there another `nixpkgs-review` command/argument that I could use to more closely approximate the conditions of that caused the bad conditions in the `pr` review shell?

If I could just figure out how to recreate that error I'm pretty confident I could fix it, but as it is I'm going mad just trying to figure out why it only shows on `pr`.  It's getting late in my timezone, so I'm gonna sleep on this, but tomorrow after work I might try to add a couple of tests to see if those have any impact.

**Edit**s from the next day, kinda just using this comment to rubber duckie:
- In both review shells (`pr` and `rev`), running `import lxml; help(lxml)` in the `python` repl shows `6.0.2` as the version.  However, `from lxml import etree` fails in `pr` and succeeds in `rev`
- `python --version` is 3.13.8 in both shells.  HOWEVER lxml is imported from `/nix/store/...-python3.12-lxml-6.0.2/` in the `pr` shell and `/nix/store/...-python3.13-lxml-6.0.2` in the `rev` shell
- Running the `pr` shell with the `-p` arguments from above causes the issue to go away.  This explains the difference between local and remote evaluation I guess.  I just wish running `nixpkgs-review rev` without the `-p` arguments didn't fry my computer so I could test that.
- `$PYTHONPATH` seems to be point to modules for `python3.12` in the broken installations and `python3.13` in the unbroken ones.  Running `from lxml import etree` always succeeds when running with a version of python that matches `$PYTHONPATH`
- Behavior can be recreated by running `nixpkgs-review rev HEAD -p passhole -p python3Packages.pykeepass-cache -p python312Packages.pykeepass-cache --sandbox`

Is this normal?  It seems like this is just a consiquence of having both a `python312Package` and a `python313Package` installed at the same time.  If a more experienced community member wouldn't mind chiming in, please let me know if there should be action on my part to address this issue.
