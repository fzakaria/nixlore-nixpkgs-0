From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord(-vencord): bump electron to v37
Date: Mon, 10 Nov 2025 22:46:53 +0000
Message-ID: <459739.r3445493309@nixpkgs.nixlore.dev>
In-Reply-To: <459739@nixpkgs.nixlore.dev>
References: <459739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459739#pullrequestreview-3445493309
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I disagree with dropping the update script, the whole point was to make electron bumps automatic.
See 703041640be466b52c6ba96d4082d27b31fb178a

Since the electron version is directly in the package expression now, the file and regex just needs to be changed slightly.

```
sed -r "s|(electron_)[0-9]+|\1$electronVersion|" -i pkgs/by-name/we/webcord/package.nix
```

Please drop https://github.com/bengsparks/nixpkgs/commit/7603716186557469fd7757f72e2d5209ff0d7317 and apply the above.
The same update script would have to be copied into `webcord-vencord`'s directory and the path adjusted of course.

And then we should update the two in-tandem.
(Actually I will probably just propose a new PR at this point.)
