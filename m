From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starsector: discussion about settings.json
Date: Sun, 08 Feb 2026 22:19:41 +0000
Message-ID: <486751.c3868420009@nixpkgs.nixlore.dev>
In-Reply-To: <486751@nixpkgs.nixlore.dev>
References: <486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486751#issuecomment-3868420009
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron I sent an e-mail to the devs asking about how they parse the `settings.json` file and this was their response:

> Hi - ahh, sorry, it is indeed a custom parser - a combination of the json
> libary from json.org, if I remember correctly (which handles stuff like
> 1.0f etc, and some trailing commas) and a custom pre-processor to remove
> comments prior to parsing the .json.
> 
> Alex

I took a look into the json.org java library (https://github.com/stleary/JSON-java) and from the tests, it seems this library can parse 'f' suffixed numbers if "strictMode" is off. So it seems we would need to manually filter the comments out (what I did already in my first try) and maybe parse it through java's json.org. 

But yeah, sadly it seems it would not be simple enough to be done fully in nix.
