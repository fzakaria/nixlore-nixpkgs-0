From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 10:56:31 +0000
Message-ID: <506150.r4105261195@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4105261195
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dtomvan. First of all, thanks for spotting the nuance!

Could you please review my rework? 🙏🏼 

Apparently, my case is fairly rare as only a limited number of packages use `buildFHSEnv`, and almost all of them do so unconditionally.

However, I did see that the [Steam package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/st/steam/package.nix) is split the same way you suggested, so I had even less fear to follow your advice.

Now my PR contains two packages in two separate commits.

I went for suffixing the wrapped package instead of the unwrapped though. I still think of the unwrapped package as the main one. For example, I hope MathWorks ships mpm in a different form one day, so there will be no need to wrap it.

I left some comments in the code and in this PR to draw attention to some details that might raise questions.

P.S. I assume that nixpkgs-vet did not run again when I fixed mpm-env in a force push.
