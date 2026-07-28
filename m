From: "FoxxMD" <FoxxMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 28 Jul 2026 18:39:34 +0000
Message-ID: <519119.c5108284599@nixpkgs.nixlore.dev>
In-Reply-To: <519119@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#issuecomment-5108284599
X-GitHub-Login: FoxxMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone :wave: The pathing improvements are implemented and available in [0.15.0-RC1](https://github.com/FoxxMD/multi-scrobbler/releases/tag/0.15.0-RC1), preview docs are [here](https://multi-scrobbler.netlify.app/installation/#config-and-data-directories) under **Config And Data Directories** section.

I'm hoping to cut a release for 0.15.0 in the next few days. **If anything needs to be changed about these paths in order to make this nix package easier then I need to know now.** It'll be a tough sell to implement another breaking change for pathing after this release is cut.

So @philocalyst @isabelroses hit me up if you have any feedback :eyes: 

P.S. this release also simplifies startup and addresses some other pain points:

* `tsx` is no longer required, `index.ts` is run directly by node 24  using built-in [type stripping](https://nodejs.org/learn/typescript/run-natively)
* At startup MS now recursively creates config/data directories if they do not exist rather than relying on docker init service to do it
