From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Fri, 16 Jan 2026 08:47:01 +0000
Message-ID: <479442.c3758806841@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3758806841
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, heh, I had also written a rust version already and hadn't gotten around to integrating it here yet 😅 [master...ElvishJerricco:nixpkgs:push-wwrosnwuvopx](https://github.com/NixOS/nixpkgs/compare/master...ElvishJerricco:nixpkgs:push-wwrosnwuvopx)
> 
> (though, I am also looking into a couple other options regarding this that's more about getting rid of bash loops than getting rid of bash logic completely)

I’m very uncomfortable about the fact that this tries to abstract the bash code instead of translating it 1:1, including all weird differences in the loops. We can’t really know which parts of this are intentional and which parts are accidentally doing the right thing, and there’s a good chance we are going to break downstream users this way.

I’d rather take the speedup and not change any of the logic.

So sorry, but if we create a rust version, it should be a line-by-line translation of the bash code.
