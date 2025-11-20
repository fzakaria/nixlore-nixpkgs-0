From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 19:00:29 +0000
Message-ID: <460445.c3559594902@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3559594902
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've never made a PR in nixpkgs that deprecates an option (mainly only done package version updates) so I'm not entirely sure how this process is done. Is this something that you could do or would be able to point me in the direction of? :)

I had to look for myself, and I think the way to add deprecation notice is to use warnings (https://nixos.org/manual/nixos/stable/#sec-assertions-warnings). I.e., if the user has configured the nutmon user != "nutmon", issue a warning.

(I wonder if it's possible to see if the option has been set, even if its the same value as the default, by looking at some meta/priority value of the setting, but I don't know if/how that's done.)
