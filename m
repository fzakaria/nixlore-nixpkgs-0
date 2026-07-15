From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-frog: Only supports English and produces error about language manager
Date: Wed, 15 Jul 2026 17:29:26 +0000
Message-ID: <541596.c4983492846@nixpkgs.nixlore.dev>
In-Reply-To: <541596@nixpkgs.nixlore.dev>
References: <541596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541596#issuecomment-4983492846
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging and found out, it is because of this line upstream: https://github.com/TenderOwl/Frog/blob/40ea293327fc574e9a5be9e6010c5fa7e9d842a6/frog/services/telemetry.py#L56

Since posthog version 6 the capture method signature changed, as can be read here: https://posthog.com/tutorials/python-v6-migration#3-update-capture-and-capture_exception-calls

nixpkgs only packages version 7 though. I don't know if version 5 is even supported or not, but that does not matter if nixpkgs doesn't package it. frog should probably be removed for the next release, because it is heavily outdated (https://github.com/TenderOwl/Frog/issues/261), has weird telemetry that should not be there in the first place (also see https://github.com/TenderOwl/Frog/issues/249 and https://github.com/TenderOwl/Frog/issues/240) and if it does not work properly there is no use of having it in the repos.

Maybe switching over to NormCap is possibility for you: https://github.com/dynobo/normcap, although it also hasn't seen much development in the last year.
Apart from that the frog developer also seems to work on a rust rewrite of frog from time to time: https://github.com/TenderOwl/frogxt. Maybe also worth a look, though maybe not ready for use yet (doesn't have releases for example).

Hope I could help, closing this for now as 'won't fix', because I can't. But happy to work on it, if upstream decides to do something or a community maintained fork appears.
